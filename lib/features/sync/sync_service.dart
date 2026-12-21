import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/app_constants.dart';
import '../../core/network/api_client.dart';
import '../../core/security/secure_store.dart';
import '../../data/database/app_database.dart';
import '../../data/models/file_object_dto.dart';
import '../dashboard/sync_ui_status.dart';
import '../device_identity/device_identity_service.dart';

enum SyncOutcome { skippedNoConsent, backoff, busy, upToDate, synced, offline, failed }

class SyncResult {
  const SyncResult(this.outcome, {this.sent = 0, this.acknowledged = 0, this.message});
  final SyncOutcome outcome;
  final int sent;
  final int acknowledged;
  final String? message;
}

/// Launch/incremental synchronisation:
///   device/check -> (register) -> read pending -> upload <=500 per batch ->
///   mark ONLY acknowledged IDs as synced.
/// Nothing unchanged is ever uploaded; failures keep the queue intact.
class SyncService {
  SyncService({
    required this.db,
    required this.prefs,
    required this.secure,
    required this.identity,
    this.onStatus,
  });

  final AppDatabase db;
  final SharedPreferences prefs;
  final SecureStore secure;
  final DeviceIdentityService identity;
  final void Function(SyncUiStatus status)? onStatus;
  static const _uuid = Uuid();

  /// Last sync error text (shown on dashboard for debugging).
  static const prefLastSyncError = 'last_sync_error';

  ApiClient _buildApi() => ApiClient(
    baseUrl: prefs.getString(AppConstants.prefApiBaseUrl) ?? AppConfig.apiBaseUrl,
    allowInsecure: kDebugMode, // release builds: HTTPS only
  );

  Future<SyncResult> run({bool manual = false}) async {
    await prefs.reload();
    if (!(prefs.getBool(AppConstants.prefCloudSyncConsent) ?? false)) {
      onStatus?.call(SyncUiStatus.cloudSyncOff);
      return const SyncResult(SyncOutcome.skippedNoConsent);
    }
    if (!manual) {
      final until = prefs.getInt(AppConstants.prefBackoffUntil) ?? 0;
      if (DateTime.now().millisecondsSinceEpoch < until) {
        return const SyncResult(SyncOutcome.backoff);
      }
    }
    if (!await db.stateDao.tryLock('sync', const Duration(minutes: 15))) {
      return const SyncResult(SyncOutcome.busy);
    }

    int? historyId;
    var sent = 0;
    var acked = 0;
    String? deviceUuid;
    try {
      final me = await identity.getOrCreate();
      deviceUuid = me.uuid;
      await db.stateDao.ensureDeviceInfo(me.uuid, me.platform, me.appVersion);
      onStatus?.call(SyncUiStatus.syncing);
      historyId = await db.stateDao.startSyncHistory(me.uuid, DateTime.now());
      if (manual) await db.pendingDao.resetFailed(me.uuid);

      final api = _buildApi();
      var token = await secure.read(AppConstants.secureDeviceToken);

      // ---- Step 2/3: device check (+ registration when allowed) ----
      // iOS Keychain survives app delete/reinstall, so a stale token from an
      // earlier install can be sent together with a brand-new device id.
      // If the server answers 401/403, drop the stale token and re-check
      // once without it so the app can register this device afresh.
      Map<String, dynamic> check;
      try {
        check = await api.deviceCheck(
            deviceId: me.uuid, appVersion: me.appVersion, token: token);
      } on ApiException catch (e) {
        if (e.isAuth && token != null) {
          await secure.delete(AppConstants.secureDeviceToken);
          token = null;
          check = await api.deviceCheck(
              deviceId: me.uuid, appVersion: me.appVersion, token: null);
        } else {
          rethrow;
        }
      }

      var isNew = check['is_new_device'] == true;
      if (check['registered'] != true) {
        final code = await secure.read(AppConstants.secureEnrollmentCode);
        final reg = await api.deviceRegister(
          deviceId: me.uuid,
          appVersion: me.appVersion,
          enrollmentCode: code,
        );
        token = reg['token'] as String?;
        if (token == null || token.isEmpty) {
          throw ApiException(message: 'Server returned no credential', code: 'no_token');
        }
        await secure.write(AppConstants.secureDeviceToken, token);
        check = {'registered': true, 'sync_mode': 'full', 'total_objects': 0};
        isNew = true;
      }
      final now = DateTime.now();
      final info = await db.stateDao.getDeviceInfo(me.uuid);
      await db.stateDao.updateDeviceInfo(
        me.uuid,
        DeviceInfosCompanion(
          lastApiCheckAt: Value(now),
          serverRegistrationStatus: const Value('registered'),
          registeredAt: info?.registeredAt == null ? Value(now) : const Value.absent(),
        ),
      );
      onStatus?.call(SyncUiStatus.registered);

      // ---- Step 4: server has nothing for us -> queue everything once ----
      final scan = await db.stateDao.getScanState();
      if ((check['sync_mode'] == 'full' || isNew) && scan.initialScanCompleted) {
        await db.pendingDao.requeueAll(me.uuid);
      }
      await db.pendingDao.cleanOrphans();

      // ---- Step 7: nothing pending -> no upload, no extra work ----
      var pending = await db.pendingDao.countPending(me.uuid);
      if (pending == 0) {
        await _success();
        await db.stateDao.finishSyncHistory(historyId, status: 'up_to_date', sent: 0, acked: 0);
        onStatus?.call(SyncUiStatus.synced);
        return const SyncResult(SyncOutcome.upToDate);
      }

      // ---- Step 5/6: batches of <= 500, ACK-driven ----
      var rejectedAny = false;
      while (true) {
        final batch = await db.pendingDao
            .nextBatch(me.uuid, AppConstants.maxBatchSize, AppConstants.maxRetries);
        if (batch.isEmpty) break;

        final objects = [for (final b in batch) FileObjectDto.fromEntity(b.file, b.pending.operation)];
        final ops = objects.map((o) => o.operation).toSet();
        final body = {
          'device_id': me.uuid,
          'batch_id': _uuid.v4(),
          'operation': ops.length == 1 ? ops.first : 'MIXED',
          'schema_version': AppConstants.schemaVersion,
          'files': [for (final o in objects) o.toJson()],
        };
        sent += batch.length;

        Map<String, dynamic> res;
        try {
          res = await api.syncFiles(token: token!, body: body);
        } on ApiException catch (e) {
          if (!e.isNetwork && !e.isAuth) {
            await db.pendingDao.markFailed(batch, e.message, AppConstants.maxRetries);
          }
          rethrow;
        }

        final ackIds = {...(res['acknowledged_ids'] as List? ?? const []).cast<String>()};
        final rejected = <String, String>{
          for (final r in (res['rejected'] as List? ?? const []))
            (r as Map)['id'].toString(): (r['errors'] ?? 'rejected').toString(),
        };

        final okItems = batch.where((b) => ackIds.contains(b.file.id)).toList();
        final badItems = batch.where((b) => rejected.containsKey(b.file.id)).toList();
        await db.pendingDao.acknowledge(okItems);
        if (badItems.isNotEmpty) {
          rejectedAny = true;
          await db.pendingDao.markFailed(
            badItems,
            rejected[badItems.first.file.id] ?? 'rejected by server',
            AppConstants.maxRetries,
          );
        }
        acked += okItems.length;
        if (okItems.isEmpty) break; // no progress -> avoid hammering the server
      }

      pending = await db.pendingDao.countPending(me.uuid);
      if (rejectedAny) {
        await db.stateDao.finishSyncHistory(historyId,
            status: 'partial', sent: sent, acked: acked, error: 'Some objects were rejected');
        onStatus?.call(SyncUiStatus.syncFailed);
        return SyncResult(SyncOutcome.failed,
            sent: sent, acknowledged: acked, message: 'Some objects were rejected');
      }
      await _success();
      await db.stateDao.finishSyncHistory(historyId, status: 'completed', sent: sent, acked: acked);
      onStatus?.call(pending == 0 ? SyncUiStatus.synced : SyncUiStatus.pending);
      return SyncResult(SyncOutcome.synced, sent: sent, acknowledged: acked);
    } on ApiException catch (e) {
      await _failure();
      await prefs.setString(prefLastSyncError, e.toString());
      if (historyId != null) {
        await db.stateDao.finishSyncHistory(
          historyId,
          status: e.isNetwork ? 'offline' : 'failed',
          sent: sent,
          acked: acked,
          error: e.message,
        );
      }
      if (e.isAuth && deviceUuid != null) {
        await db.stateDao.updateDeviceInfo(
          deviceUuid,
          const DeviceInfosCompanion(serverRegistrationStatus: Value('rejected')),
        );
      }
      onStatus?.call(e.isNetwork ? SyncUiStatus.offline : SyncUiStatus.syncFailed);
      return SyncResult(
        e.isNetwork ? SyncOutcome.offline : SyncOutcome.failed,
        sent: sent,
        acknowledged: acked,
        message: e.toString(),
      );
    } catch (e) {
      await _failure();
      await prefs.setString(prefLastSyncError, e.toString());
      if (historyId != null) {
        await db.stateDao.finishSyncHistory(historyId,
            status: 'failed', sent: sent, acked: acked, error: e.toString());
      }
      onStatus?.call(SyncUiStatus.syncFailed);
      return SyncResult(SyncOutcome.failed, sent: sent, acknowledged: acked, message: '$e');
    } finally {
      await db.stateDao.unlock('sync');
    }
  }

  Future<void> _success() async {
    await prefs.setInt(AppConstants.prefSyncFailures, 0);
    await prefs.setInt(AppConstants.prefBackoffUntil, 0);
    await prefs.remove(prefLastSyncError);
    final id = await identity.getOrCreate();
    final now = DateTime.now();
    await db.stateDao.updateDeviceInfo(
      id.uuid,
      DeviceInfosCompanion(lastApiCheckAt: Value(now), lastSuccessfulSyncAt: Value(now)),
    );
  }

  /// Exponential backoff: 30s, 60s, 2m ... capped at 1 hour.
  Future<void> _failure() async {
    final n = (prefs.getInt(AppConstants.prefSyncFailures) ?? 0) + 1;
    final delaySec = min(3600, 30 * pow(2, n - 1).toInt());
    await prefs.setInt(AppConstants.prefSyncFailures, n);
    await prefs.setInt(
      AppConstants.prefBackoffUntil,
      DateTime.now().add(Duration(seconds: delaySec)).millisecondsSinceEpoch,
    );
  }

  /// Revoke this device's server credential (self-revocation) and forget it.
  Future<void> revokeCredential() async {
    final me = await identity.getOrCreate();
    final token = await secure.read(AppConstants.secureDeviceToken);
    if (token != null) {
      await _buildApi().revokeSelf(deviceId: me.uuid, token: token);
    }
    await secure.delete(AppConstants.secureDeviceToken);
    await db.stateDao.updateDeviceInfo(
      me.uuid,
      const DeviceInfosCompanion(serverRegistrationStatus: Value('revoked')),
    );
  }
}
