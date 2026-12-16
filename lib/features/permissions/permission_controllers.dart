import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:photo_manager/photo_manager.dart' as pm;

import '../../data/models/device_models.dart';
import '../../platform/android/storage_bridge.dart';
import '../../platform/ios/ios_photo_scanner.dart';

class PermissionController extends AsyncNotifier<PermissionState> {
  @override
  Future<PermissionState> build() async {
    if (Platform.isIOS) {
      return _iosPermissionState();
    }

    return ref.read(storageBridgeProvider).permissionState();
  }

  Future<PermissionState> _iosPermissionState() async {
    final permission =
        await ref.read(iosPhotoScannerProvider).currentPermission();

    return PermissionState(
      sdk: 0,
      anyMedia: permission.hasAccess,
      allMedia: permission == pm.PermissionState.authorized,
      allFiles: false,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      if (Platform.isIOS) {
        return _iosPermissionState();
      }

      return ref.read(storageBridgeProvider).permissionState();
    });
  }

  Future<void> requestMedia() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      if (Platform.isIOS) {
        await ref.read(iosPhotoScannerProvider).requestPermission();
        return _iosPermissionState();
      }

      return ref.read(storageBridgeProvider).requestMediaPermission();
    });
  }

  Future<void> openAllFilesSettings() async {
    if (Platform.isIOS) {
      await ref.read(iosPhotoScannerProvider).openSettings();
      await refresh();
      return;
    }

    await ref.read(storageBridgeProvider).openAllFilesSettings();
  }

  Future<void> manageLimitedPhotos() async {
    if (!Platform.isIOS) return;

    await ref.read(iosPhotoScannerProvider).manageLimitedPhotos();
    await refresh();
  }
}

final permissionProvider =
    AsyncNotifierProvider<PermissionController, PermissionState>(
  PermissionController.new,
);

class FoldersController extends AsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() async {
    if (Platform.isIOS) return const [];

    return ref.read(storageBridgeProvider).persistedFolders();
  }

  Future<void> add() async {
    if (Platform.isIOS) return;

    final bridge = ref.read(storageBridgeProvider);
    final picked = await bridge.pickFolder();

    if (picked != null) {
      state = AsyncData(await bridge.persistedFolders());
    }
  }

  Future<void> remove(String uri) async {
    if (Platform.isIOS) return;

    final bridge = ref.read(storageBridgeProvider);
    await bridge.releaseFolder(uri);

    state = AsyncData(await bridge.persistedFolders());
  }
}

final foldersProvider = AsyncNotifierProvider<FoldersController, List<String>>(
  FoldersController.new,
);
