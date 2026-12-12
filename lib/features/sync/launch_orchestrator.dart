import 'dart:async';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/notification_service.dart';
import '../../data/database/app_database.dart';
import '../../platform/android/storage_bridge.dart';
import '../device_identity/device_identity_service.dart';
import '../storage_scan/scan_service.dart';
import 'sync_service.dart';

/// Implements the "app opened" flow:
///  1. local data is already usable (dashboard never waits for network)
///  2. scan ONLY if needed (first run, MediaStore generation changed, or stale)
///  3. device/check + upload of pending objects only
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
    await db.stateDao.ensureDeviceInfo(me.uuid, me.platform, me.appVersion);
    _startObserving();
    try {
      await bridge.scheduleBackground(true);
    } catch (_) {}
    try {
      await scanIfNeeded();
    } catch (_) {
      // Scan problems must never block sync of already-pending data.
    }
    await sync.run();
  }

  /// Scans only when there is a reason to. Returns true if a scan ran.
  Future<bool> scanIfNeeded() async {
    final perm = await bridge.permissionState();
    final folders = await bridge.persistedFolders();
    final hasAccess = perm.hasMediaAccess || folders.isNotEmpty;
    await db.stateDao.updateScanState(ScanStatesCompanion(
      permissionStatus: Value(hasAccess ? (perm.allMedia || perm.allFiles ? 'granted' : 'partial') : 'denied'),
    ));
    if (!hasAccess) return false;

    final st = await db.stateDao.getScanState();
    if (!st.initialScanCompleted) {
      return (await scan.run(ScanType.full)) != null;
    }
    final gen = perm.hasMediaAccess ? await bridge.mediaGeneration() : null;
    final last = st.lastReconciliationAt ?? st.lastFullScanAt;
    final stale = last == null || DateTime.now().difference(last) > AppConstants.reconcileInterval;
    final mediaChanged = gen != null && gen != st.mediaGeneration;
    if (mediaChanged || (stale && (gen == null || folders.isNotEmpty))) {
      return (await scan.run(ScanType.reconcile)) != null;
    }
    return false; // nothing changed -> no scan, no DB writes
  }

  void _startObserving() {
    _observer ??= bridge.changes.listen((_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(seconds: 5), () async {
        try {
          await scan.run(ScanType.reconcile);
          if (prefs.getBool(AppConstants.prefAutoSync) ?? false) await sync.run();
        } catch (_) {}
      });
    }, onError: (_) {});
  }

  Future<void> manualSync() => sync.run(manual: true);

  Future<void> fullRescan() async {
    await scan.run(ScanType.full);
    if (prefs.getBool(AppConstants.prefAutoSync) ?? false) await sync.run();
  }

  /// WorkManager entry (background isolate): reconcile + sync, no UI.
  Future<void> runBackgroundCycle() async {
    await prefs.reload();
    try {
      await scanIfNeeded();
    } catch (_) {}
    if (prefs.getBool(AppConstants.prefAutoSync) ?? false) {
      final r = await sync.run();
      final failures = prefs.getInt(AppConstants.prefSyncFailures) ?? 0;
      if ((r.outcome == SyncOutcome.failed) && failures >= 3) {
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
