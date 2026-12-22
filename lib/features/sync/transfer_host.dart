import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:photo_manager/photo_manager.dart';

import '../../core/config/app_config.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/providers.dart';
import '../../platform/ios/ios_folder_access.dart';
import '../../push_service.dart';
import '../../transfer_service.dart';

const MethodChannel _storageChannel = MethodChannel('ssa/storage');

/// Converts the sync API URL into the transfer API URL.
String _transferBaseUrl(String apiBase) {
  var base = apiBase.trim();

  while (base.endsWith('/')) {
    base = base.substring(0, base.length - 1);
  }

  if (base.endsWith('index.php')) {
    base = base.substring(
      0,
      base.length - 'index.php'.length,
    );
  }

  if (base.endsWith('transfer.php')) {
    return '$base?route=';
  }

  return '$base/transfer.php?route=';
}

/// iOS only: resolves a Photos reference ("ph://<assetId>") to a real file.
///
/// Photos assets have no file path on iOS, so the asset is loaded through
/// photo_manager, which writes the original into the app's temp directory.
/// Returns null when the asset no longer exists or cannot be read.
Future<String?> _resolveIosPhoto(String ref) async {
  final assetId = ref.substring('ph://'.length);

  if (assetId.isEmpty) {
    debugPrint('TRANSFER ios: empty asset id');
    return null;
  }

  try {
    final asset = await AssetEntity.fromId(assetId);

    if (asset == null) {
      debugPrint('TRANSFER ios: asset not found for id=$assetId');
      return null;
    }

    // First try: file already available on the device.
    File? file = await asset.originFile;

    // Second try: original is in iCloud ("Optimize iPhone Storage").
    // A progress handler lets Photos download it first.
    if (file == null) {
      debugPrint('TRANSFER ios: originFile null, trying iCloud download');
      file = await asset.loadFile(
        isOrigin: true,
        progressHandler: PMProgressHandler(),
      );
    }

    if (file == null || !await file.exists()) {
      debugPrint('TRANSFER ios: could not load file for id=$assetId');
      return null;
    }

    debugPrint(
      'TRANSFER ios: asset ready ${file.path} size=${await file.length()}',
    );

    return file.path;
  } catch (e) {
    debugPrint('TRANSFER ios resolve error: $e');
    return null;
  }
}

/// Finds the real file on this phone for a transfer request.
///
/// content:// references are copied through Android ContentResolver
/// into the application's private cache directory.
/// ph:// references (iOS Photos) are loaded through photo_manager.
Future<String?> _resolveLocalPath(TransferRequest r) async {
  final ref = r.localReference;

  debugPrint(
    'TRANSFER resolve: name=${r.fileName} '
        'uuid=${r.fileUuid} ref=$ref',
  );

  if (ref == null || ref.isEmpty) {
    debugPrint('TRANSFER resolve failed: reference is empty');
    return null;
  }

  // iOS Photos library asset.
  if (Platform.isIOS && ref.startsWith('ph://')) {
    return _resolveIosPhoto(ref);
  }

  // iOS song from the Music library: exported to a temp m4a file first.
  if (Platform.isIOS && ref.startsWith(IosMusicAccess.scheme)) {
    final path = await IosMusicAccess.exportSong(ref);
    debugPrint('TRANSFER ios music: ref=$ref -> $path');
    return path;
  }

  // iOS file inside a folder the user granted once (PDF, Word, audio, ...).
  if (Platform.isIOS && ref.startsWith(IosFolderAccess.scheme)) {
    final path = await IosFolderAccess.resolvePath(ref);
    debugPrint('TRANSFER ios folder file: ref=$ref -> $path');
    return path;
  }

  // Android ContentResolver URI.
  if (ref.startsWith('content://')) {
    try {
      final cachedPath = await _storageChannel.invokeMethod<String>(
        'copyContentUriToCache',
        {'uri': ref},
      );

      if (cachedPath == null || cachedPath.isEmpty) {
        debugPrint('TRANSFER content copy returned empty path');
        return null;
      }

      final cachedFile = File(cachedPath);

      if (await cachedFile.exists()) {
        debugPrint(
          'TRANSFER content file copied to cache: $cachedPath '
              'size=${await cachedFile.length()}',
        );

        return cachedPath;
      }

      debugPrint('TRANSFER cached file does not exist: $cachedPath');
      return null;
    } on PlatformException catch (e) {
      debugPrint(
        'TRANSFER content URI copy failed: '
            '${e.code} ${e.message}',
      );
      return null;
    } catch (e) {
      debugPrint('TRANSFER content URI error: $e');
      return null;
    }
  }

  final candidates = <String>[];

  if (ref.startsWith('file://')) {
    candidates.add(Uri.parse(ref).toFilePath());
  } else if (ref.startsWith('/')) {
    candidates.add(ref);
  } else if (!ref.contains('://')) {
    candidates.add('/storage/emulated/0/$ref');
  }

  for (final path in candidates) {
    try {
      final file = File(path);

      if (await file.exists()) {
        debugPrint('TRANSFER file found: $path');
        return path;
      }
    } catch (e) {
      debugPrint('TRANSFER path check failed: $e');
    }
  }

  debugPrint('TRANSFER resolve failed: file not found for ref=$ref');
  return null;
}

final transferServiceProvider = Provider<TransferService>((ref) {
  final prefs = ref.watch(sharedPrefsProvider);
  final secure = ref.watch(secureStoreProvider);

  return TransferService(
    baseUrl: _transferBaseUrl(
      prefs.getString(AppConstants.prefApiBaseUrl) ??
          AppConfig.apiBaseUrl,
    ),

    getToken: () async {
      // No cloud-sync consent means no transfer requests.
      if (!(prefs.getBool(AppConstants.prefCloudSyncConsent) ?? false)) {
        return null;
      }

      return secure.read(AppConstants.secureDeviceToken);
    },

    resolveLocalPath: _resolveLocalPath,
  );
});

/// Wrap the home screen with this widget.
/// It listens for requests and displays the Approve / Reject dialog.
class TransferHost extends ConsumerStatefulWidget {
  const TransferHost({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  ConsumerState<TransferHost> createState() => _TransferHostState();
}

class _TransferHostState extends ConsumerState<TransferHost> {
  @override
  void initState() {
    super.initState();

    // Start optional push service once.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      PushService.start(
        ref.read(transferServiceProvider),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final service = ref.watch(transferServiceProvider);

    return TransferRequestListener(
      service: service,
      triggers: PushService.triggers,
      child: widget.child,
    );
  }
}
