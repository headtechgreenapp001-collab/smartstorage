import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/device_models.dart';
import '../../data/models/scanned_file.dart';

/// Dart side of the Kotlin channels (see StorageChannels.kt).
/// Kotlin does only what Flutter cannot: MediaStore, SAF, permissions,
/// ContentObserver and WorkManager. No business logic lives there.
class StorageBridge {
  static const _method = MethodChannel('ssa/storage');
  static const _events = EventChannel('ssa/changes');

  Future<PermissionState> permissionState() async {
    final m = await _method.invokeMapMethod<dynamic, dynamic>('permissionState');
    return m == null ? PermissionState.unknown : PermissionState.fromMap(m);
  }

  Future<PermissionState> requestMediaPermission() async {
    final m = await _method.invokeMapMethod<dynamic, dynamic>('requestMediaPermission');
    return m == null ? PermissionState.unknown : PermissionState.fromMap(m);
  }

  Future<void> openAllFilesSettings() => _method.invokeMethod('openAllFilesSettings');

  Future<String?> pickFolder() => _method.invokeMethod<String>('pickFolder');

  Future<List<String>> persistedFolders() async {
    final l = await _method.invokeListMethod<String>('persistedFolders');
    return l ?? const [];
  }

  Future<void> releaseFolder(String uri) =>
      _method.invokeMethod('releaseFolder', {'uri': uri});

  Future<StorageStats?> storageStats() async {
    final m = await _method.invokeMapMethod<String, dynamic>('storageStats');
    if (m == null) return null;
    final total = (m['total'] as num?)?.toInt() ?? 0;
    final free = (m['free'] as num?)?.toInt() ?? 0;
    if (total <= 0) return null;
    return StorageStats(totalBytes: total, freeBytes: free);
  }

  /// MediaStore generation counter (Android 11+). Null when unsupported.
  Future<int?> mediaGeneration() async {
    final g = await _method.invokeMethod<num>('mediaGeneration');
    return g?.toInt();
  }

  Future<MediaPage> queryMedia({required int afterId, required int limit}) async {
    final m = await _method.invokeMapMethod<String, dynamic>(
      'queryMedia',
      {'afterId': afterId, 'limit': limit},
    );
    if (m == null) return const MediaPage(items: [], lastId: 0, done: true);
    final items = (m['items'] as List)
        .map((e) => ScannedFile.fromMap(e as Map<dynamic, dynamic>))
        .toList();
    return MediaPage(
      items: items,
      lastId: (m['lastId'] as num).toInt(),
      done: m['done'] == true,
    );
  }

  /// Throws PlatformException(code: 'permission_lost') if the folder grant is gone.
  Future<List<ScannedFile>> scanFolder(String treeUri) async {
    final l = await _method.invokeListMethod<dynamic>('scanFolder', {'uri': treeUri});
    return (l ?? const [])
        .map((e) => ScannedFile.fromMap(e as Map<dynamic, dynamic>))
        .toList();
  }

  Future<void> scheduleBackground(bool enabled) =>
      _method.invokeMethod('scheduleBackground', {'enabled': enabled});

  /// Fires (debounced natively) when MediaStore reports a change.
  /// ContentObserver is not guaranteed to see every change, so launch-time
  /// generation checks and periodic reconciliation remain as a safety net.
  Stream<void> get changes => _events.receiveBroadcastStream().map((_) {});
}

final storageBridgeProvider = Provider<StorageBridge>((ref) => StorageBridge());
