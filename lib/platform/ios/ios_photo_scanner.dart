
import 'package:photo_manager/photo_manager.dart';

import '../../data/models/scanned_file.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



class IosPhotoScanner {
  Future<PermissionState> requestPermission() {
    return PhotoManager.requestPermissionExtend();
  }

  Future<PermissionState> currentPermission() async {
    return await PhotoManager.requestPermissionExtend();
  }

  Future<void> openSettings() async {
    await PhotoManager.openSetting();
  }

  Future<void> manageLimitedPhotos() async {
    final state = await currentPermission();

    if (state == PermissionState.limited) {
      await PhotoManager.presentLimited();
    }
  }

  Future<List<ScannedFile>> scan({
    int pageSize = 100,
    void Function(int scanned)? onProgress,
  }) async {
    final permission = await currentPermission();

    if (!permission.hasAccess) {
      throw StateError(
        'Photos permission is not granted. Please allow Photos access in iPhone Settings.',
      );
    }

    final total = await PhotoManager.getAssetCount();

    final List<ScannedFile> results = [];

    if (total == 0) {
      onProgress?.call(0);
      return results;
    }

    final pageCount = (total / pageSize).ceil();

    for (var page = 0; page < pageCount; page++) {
      final assets = await PhotoManager.getAssetListPaged(
        page: page,
        pageCount: pageSize,
      );

      for (final asset in assets) {
        final name = await asset.titleAsync;

        final mime = asset.mimeType ??
            (asset.type == AssetType.video
                ? 'video/quicktime'
                : 'image/heic');

        final extension = _extensionFromMime(mime, name);

        final modifiedSeconds =
            asset.modifiedDateSecond ?? asset.createDateSecond ?? 0;

        results.add(
          ScannedFile(
            sourceKey: 'ios_photos:${asset.id}',
            source: 'ios_photos',
            name: name.isNotEmpty ? name : 'photo_$page$extension',
            sizeBytes: await asset.fileSize,
            modifiedMs: modifiedSeconds * 1000,
            contentUri: 'ph://${asset.id}',
            mime: mime,
            mediaType: asset.type == AssetType.video ? 3 : 1,
            path: null,
          ),
        );
      }

      onProgress?.call(results.length);
    }

    return results;
  }

  String _extensionFromMime(String mime, String name) {
    final existing = name.contains('.')
        ? name.split('.').last.toLowerCase()
        : '';

    if (existing.isNotEmpty) return '.$existing';

    const extensions = {
      'image/jpeg': '.jpg',
      'image/png': '.png',
      'image/heic': '.heic',
      'image/heif': '.heif',
      'image/gif': '.gif',
      'image/webp': '.webp',
      'video/quicktime': '.mov',
      'video/mp4': '.mp4',
      'video/x-m4v': '.m4v',
    };

    return extensions[mime] ?? '';
  }
}
final iosPhotoScannerProvider = Provider<IosPhotoScanner>(
      (ref) => IosPhotoScanner(),
);
