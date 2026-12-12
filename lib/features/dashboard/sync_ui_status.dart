import 'package:flutter/material.dart';

/// All statuses required by the spec. Phase 1 only produces
/// [cloudSyncOff] and [pending]; the rest are wired up in later phases.
enum SyncUiStatus {
  cloudSyncOff('Cloud sync off', Icons.cloud_off_rounded),
  registered('Registered', Icons.verified_rounded),
  syncing('Syncing', Icons.sync_rounded),
  synced('Synced', Icons.cloud_done_rounded),
  pending('Pending', Icons.schedule_rounded),
  offline('Offline', Icons.wifi_off_rounded),
  permissionRequired('Permission required', Icons.lock_outline_rounded),
  syncFailed('Sync failed', Icons.error_outline_rounded);

  const SyncUiStatus(this.label, this.icon);
  final String label;
  final IconData icon;
}
