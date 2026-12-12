import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/providers.dart';
import '../../data/database/database_provider.dart';
import '../../platform/android/storage_bridge.dart';
import '../dashboard/sync_ui_status.dart';
import '../device_identity/device_identity_provider.dart';
import '../settings/app_settings.dart';
import '../storage_scan/scan_service.dart';
import 'launch_orchestrator.dart';
import 'sync_service.dart';

final scanProgressProvider = StateProvider<int>((ref) => 0);

class SyncStatusNotifier extends Notifier<SyncUiStatus> {
  @override
  SyncUiStatus build() {
    ref.listen<bool>(settingsProvider.select((s) => s.cloudSyncConsent), (_, on) {
      if (!on) {
        state = SyncUiStatus.cloudSyncOff;
      } else if (state == SyncUiStatus.cloudSyncOff) {
        state = SyncUiStatus.pending;
      }
    });
    return ref.read(settingsProvider).cloudSyncConsent
        ? SyncUiStatus.pending
        : SyncUiStatus.cloudSyncOff;
  }

  void set(SyncUiStatus s) => state = s;
}

final syncStatusProvider =
    NotifierProvider<SyncStatusNotifier, SyncUiStatus>(SyncStatusNotifier.new);

final scanServiceProvider = Provider<ScanService>((ref) => ScanService(
      db: ref.watch(databaseProvider),
      bridge: ref.watch(storageBridgeProvider),
      identity: ref.watch(deviceIdentityServiceProvider),
      onProgress: (n) => ref.read(scanProgressProvider.notifier).state = n,
    ));

final syncServiceProvider = Provider<SyncService>((ref) => SyncService(
      db: ref.watch(databaseProvider),
      prefs: ref.watch(sharedPrefsProvider),
      secure: ref.watch(secureStoreProvider),
      identity: ref.watch(deviceIdentityServiceProvider),
      onStatus: (s) => ref.read(syncStatusProvider.notifier).set(s),
    ));

final orchestratorProvider = Provider<LaunchOrchestrator>((ref) {
  final o = LaunchOrchestrator(
    db: ref.watch(databaseProvider),
    bridge: ref.watch(storageBridgeProvider),
    scan: ref.watch(scanServiceProvider),
    sync: ref.watch(syncServiceProvider),
    identity: ref.watch(deviceIdentityServiceProvider),
    prefs: ref.watch(sharedPrefsProvider),
  );
  ref.onDispose(o.dispose);
  return o;
});
