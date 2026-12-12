import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/device_models.dart';
import '../../platform/android/storage_bridge.dart';

class PermissionController extends AsyncNotifier<PermissionState> {
  @override
  Future<PermissionState> build() => ref.read(storageBridgeProvider).permissionState();

  Future<void> refresh() async {
    state = AsyncData(await ref.read(storageBridgeProvider).permissionState());
  }

  Future<void> requestMedia() async {
    state = AsyncData(await ref.read(storageBridgeProvider).requestMediaPermission());
  }

  Future<void> openAllFilesSettings() =>
      ref.read(storageBridgeProvider).openAllFilesSettings();
}

final permissionProvider =
    AsyncNotifierProvider<PermissionController, PermissionState>(PermissionController.new);

class FoldersController extends AsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() => ref.read(storageBridgeProvider).persistedFolders();

  Future<void> add() async {
    final picked = await ref.read(storageBridgeProvider).pickFolder();
    if (picked != null) {
      state = AsyncData(await ref.read(storageBridgeProvider).persistedFolders());
    }
  }

  Future<void> remove(String uri) async {
    await ref.read(storageBridgeProvider).releaseFolder(uri);
    state = AsyncData(await ref.read(storageBridgeProvider).persistedFolders());
  }
}

final foldersProvider =
    AsyncNotifierProvider<FoldersController, List<String>>(FoldersController.new);
