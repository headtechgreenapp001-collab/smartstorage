
import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/notification_service.dart';
import '../../data/database/app_database.dart';
import '../../platform/android/storage_bridge.dart';
import '../device_identity/device_identity_service.dart';
import '../storage_scan/scan_service.dart';
import 'sync_service.dart';

/// Coordinates app launch, scanning and metadata synchronisation.
///
/// Android:
/// - Uses MediaStore generation and SAF folder access.
/// - Uses the Android storage change observer.
///
/// iOS:
/// - Uses the Photos scanner through ScanService.
/// - Never calls Android storage MethodChannels.
class LaunchOrchestrator {
  LaunchOrchestrator({
    required this.db,
    required this.bridge,
    required this.scan,
    required this.sync,
    required this.identity,
    required this.prefs,
  });

  final AppDatabase db;
  final StorageBridge bridge;
  final ScanService scan;
  final SyncService sync;
  final DeviceIdentityService identity;
  final SharedPreferences prefs;

  StreamSubscription<void>? _observer;
  Timer? _debounce;

  Future<void> onAppLaunch() async {
    final me = await identity.getOrCreate();

    await db.stateDao.ensureDeviceInfo(
      me.uuid,
      me.platform,
      me.appVersion,
    );

    // Android-only background scheduling and change observation.
    if (Platform.isAndroid) {
      _startObserving();

      try {
        await bridge.scheduleBackground(true);
      } catch (_) {}
    }

    try {
      await scanIfNeeded();
    } catch (_) {
      // A scan failure must not block pending metadata sync.
    }

    await sync.run();
  }

  /// Scans only when required.
  ///
  /// Android uses MediaStore generation and SAF folders.
  /// iOS uses the Photos scanner and database scan timestamps.
  Future<bool> scanIfNeeded() async {
    if (Platform.isIOS) {
      final st = await db.stateDao.getScanState();

      if (!st.initialScanCompleted) {
        return (await scan.run(ScanType.full)) != null;
      }

      final last = st.lastReconciliationAt ?? st.lastFullScanAt;

      final stale = last == null ||
          DateTime.now().difference(last) >
              AppConstants.reconcileInterval;

      if (stale) {
        return (await scan.run(ScanType.reconcile)) != null;
      }

      return false;
    }

    // Existing Android permission and folder handling.
    final perm = await bridge.permissionState();
    final folders = await bridge.persistedFolders();

    final hasAccess = perm.hasMediaAccess || folders.isNotEmpty;

    await db.stateDao.updateScanState(
      ScanStatesCompanion(
        permissionStatus: Value(
          hasAccess
              ? (perm.allMedia || perm.allFiles
              ? 'granted'
              : 'partial')
              : 'denied',
        ),
      ),
    );

    if (!hasAccess) return false;

    final st = await db.stateDao.getScanState();

    if (!st.initialScanCompleted) {
      return (await scan.run(ScanType.full)) != null;
    }

    final gen = perm.hasMediaAccess
        ? await bridge.mediaGeneration()
        : null;

    final last = st.lastReconciliationAt ?? st.lastFullScanAt;

    final stale = last == null ||
        DateTime.now().difference(last) >
            AppConstants.reconcileInterval;

    final mediaChanged =
        gen != null && gen != st.mediaGeneration;

    if (mediaChanged || (stale && (gen == null || folders.isNotEmpty))) {
      return (await scan.run(ScanType.reconcile)) != null;
    }

    return false;
  }

  /// Android storage change observer.
  /// iOS does not use the Android EventChannel.
  void _startObserving() {
    if (!Platform.isAndroid) return;

    _observer ??= bridge.changes.listen(
          (_) {
        _debounce?.cancel();

        _debounce = Timer(
          const Duration(seconds: 5),
              () async {
            try {
              await scan.run(ScanType.reconcile);

              if (prefs.getBool(AppConstants.prefAutoSync) ?? false) {
                await sync.run();
              }
            } catch (_) {}
          },
        );
      },
      onError: (_) {},
    );
  }

  /// Manual Sync:
  /// iOS scans Photos metadata first, then syncs.
  /// Android retains its previous sync-only behavior.
  Future<void> manualSync() async {
    if (Platform.isIOS) {
      await scan.run(ScanType.full);
    }

    await sync.run(manual: true);
  }

  /// User-requested full scan.
  Future<void> fullRescan() async {
    await scan.run(ScanType.full);

    if (prefs.getBool(AppConstants.prefAutoSync) ?? false) {
      await sync.run();
    }
  }

  /// Background cycle, primarily for Android WorkManager.
  Future<void> runBackgroundCycle() async {
    await prefs.reload();

    try {
      await scanIfNeeded();
    } catch (_) {}

    if (prefs.getBool(AppConstants.prefAutoSync) ?? false) {
      final r = await sync.run();

      final failures =
          prefs.getInt(AppConstants.prefSyncFailures) ?? 0;

      if (r.outcome == SyncOutcome.failed && failures >= 3) {
        await NotificationService.show(
          'Sync problem',
          'File metadata could not be synchronised. Open the app to check.',
        );
      }
    }
  }

  void dispose() {
    _debounce?.cancel();
    _observer?.cancel();
    _observer = null;
  }
}
