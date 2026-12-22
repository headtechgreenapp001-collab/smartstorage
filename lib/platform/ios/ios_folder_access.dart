// lib/platform/ios/ios_folder_access.dart
//
// iOS has no "all files access". The closest equivalent of Android's
// "Add folder" is: the user picks a folder ONCE in the Files picker and iOS
// lets the app keep access to it (security-scoped bookmark, stored natively
// in AppDelegate.swift -> FolderAccess). After that the folder and all its
// sub-folders are scanned automatically and files are read in place at
// approval time. Nothing is copied.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/scanned_file.dart';

class IosFolder {
  const IosFolder({required this.id, required this.name, required this.path});

  final String id;
  final String name;
  final String path;

  factory IosFolder.fromMap(Map<dynamic, dynamic> m) => IosFolder(
    id: m['id'] as String,
    name: (m['name'] as String?) ?? 'Folder',
    path: m['path'] as String,
  );
}

class IosFolderAccess {
  IosFolderAccess._();

  static const _channel = MethodChannel('ssa/ios_folders');
  static const scheme = 'ifolder://';

  /// Opens the iOS folder picker. Returns null if the user cancels.
  static Future<IosFolder?> pickFolder() async {
    final m = await _channel.invokeMethod<Map<dynamic, dynamic>>('pickFolder');
    return m == null ? null : IosFolder.fromMap(m);
  }

  /// All folders the user granted earlier (access is re-opened here).
  static Future<List<IosFolder>> folders() async {
    try {
      final list =
          await _channel.invokeMethod<List<dynamic>>('resolveFolders') ??
              const [];
      return [for (final e in list) IosFolder.fromMap(e as Map)];
    } on PlatformException catch (e) {
      debugPrint('IosFolderAccess.folders: ${e.code} ${e.message}');
      return const [];
    } on MissingPluginException {
      debugPrint('IosFolderAccess: native channel missing (AppDelegate?)');
      return const [];
    }
  }

  static Future<void> removeFolder(String id) async {
    await _channel.invokeMethod<void>('removeFolder', {'id': id});
  }

  /// Every file under [folder] (recursive), as scanner items.
  static Future<List<ScannedFile>> scanFolder(IosFolder folder) async {
    final root = Directory(folder.path);
    final out = <ScannedFile>[];

    final stream = root
        .list(recursive: true, followLinks: false)
        .handleError((_) {}, test: (e) => e is FileSystemException);

    await for (final e in stream) {
      if (e is! File) continue;

      var rel = e.path.substring(folder.path.length);
      if (rel.startsWith('/')) rel = rel.substring(1);
      if (rel.isEmpty) continue;

      final parts = rel.split('/');
      // Skip hidden files/folders and iCloud placeholders (.name.icloud).
      if (parts.any((p) => p.startsWith('.'))) continue;

      final name = parts.last;
      final stat = await e.stat();
      final dot = name.lastIndexOf('.');
      final ext = dot > 0 ? name.substring(dot + 1).toLowerCase() : '';

      out.add(
        ScannedFile(
          sourceKey: 'ios_folder:${folder.id}:$rel',
          source: 'ios_folder',
          name: name,
          sizeBytes: stat.size,
          modifiedMs: stat.modified.millisecondsSinceEpoch,
          contentUri: '$scheme${folder.id}/$rel',
          mime: _mimeFor(ext),
          mediaType: null,
          path: null,
        ),
      );
    }

    return out;
  }

  /// "ifolder://<folderId>/<relative path>" -> absolute path, or null.
  static Future<String?> resolvePath(String ref) async {
    if (!ref.startsWith(scheme)) return null;

    final rest = ref.substring(scheme.length);
    final slash = rest.indexOf('/');
    if (slash <= 0) return null;

    final id = rest.substring(0, slash);
    final rel = rest.substring(slash + 1);

    for (final f in await folders()) {
      if (f.id != id) continue;
      final file = File('${f.path}/$rel');
      if (await file.exists()) return file.path;
      debugPrint('IosFolderAccess: file missing ${file.path}');
      return null;
    }

    debugPrint('IosFolderAccess: folder $id no longer granted');
    return null;
  }

  static String? _mimeFor(String ext) {
    const m = {
      'pdf': 'application/pdf',
      'doc': 'application/msword',
      'docx':
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
      'xls': 'application/vnd.ms-excel',
      'xlsx':
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      'ppt': 'application/vnd.ms-powerpoint',
      'pptx':
      'application/vnd.openxmlformats-officedocument.presentationml.presentation',
      'txt': 'text/plain',
      'csv': 'text/csv',
      'zip': 'application/zip',
      'mp3': 'audio/mpeg',
      'm4a': 'audio/mp4',
      'wav': 'audio/wav',
      'aac': 'audio/aac',
      'mp4': 'video/mp4',
      'mov': 'video/quicktime',
      'jpg': 'image/jpeg',
      'jpeg': 'image/jpeg',
      'png': 'image/png',
      'heic': 'image/heic',
    };
    return m[ext];
  }
}


/// Songs stored on the phone (Music app library). DRM / streaming-only songs
/// have no file and are skipped by iOS itself.
class IosMusicAccess {
  IosMusicAccess._();

  static const _channel = MethodChannel('ssa/ios_folders');
  static const scheme = 'imusic://';

  static Future<bool> requestPermission() async {
    try {
      return await _channel.invokeMethod<bool>('requestMusic') ?? false;
    } catch (e) {
      debugPrint('IosMusicAccess.requestPermission: $e');
      return false;
    }
  }

  static Future<List<ScannedFile>> listSongs() async {
    try {
      final list =
          await _channel.invokeMethod<List<dynamic>>('listSongs') ?? const [];

      return [
        for (final e in list)
              () {
            final m = e as Map;
            final ext = ((m['ext'] as String?) ?? 'm4a').toLowerCase();
            final title = (m['title'] as String?) ?? 'Song';
            final id = m['id'] as String;
            return ScannedFile(
              sourceKey: 'ios_music:$id',
              source: 'ios_music',
              name: '$title.$ext',
              sizeBytes: (m['size'] as num?)?.toInt() ?? 1,
              modifiedMs: (m['modifiedMs'] as num?)?.toInt() ?? 0,
              contentUri: '$scheme$id',
              mime: 'audio/$ext',
              mediaType: 2,
              path: null,
            );
          }(),
      ];
    } catch (e) {
      debugPrint('IosMusicAccess.listSongs: $e');
      return const [];
    }
  }

  /// "imusic://<persistentId>" -> exported temp file path (m4a), or null.
  static Future<String?> exportSong(String ref) async {
    if (!ref.startsWith(scheme)) return null;
    try {
      return await _channel.invokeMethod<String>(
        'exportSong',
        {'id': ref.substring(scheme.length)},
      );
    } catch (e) {
      debugPrint('IosMusicAccess.exportSong: $e');
      return null;
    }
  }
}

/// Call once right after the first frame when the app opens on iOS.
/// Shows, one after another: Photos permission, Music permission and
/// (only the very first time, if no folder is granted yet) the folder picker.
class IosStartupPermissions {
  IosStartupPermissions._();

  static const _prefFolderAsked = 'ios_folder_prompted';

  static Future<void> run(SharedPreferences prefs) async {
    if (!Platform.isIOS) return;

    try {
      await PhotoManager.requestPermissionExtend();
    } catch (e) {
      debugPrint('Startup photos permission: $e');
    }

    await IosMusicAccess.requestPermission();

    final granted = await IosFolderAccess.folders();
    if (granted.isEmpty && !(prefs.getBool(_prefFolderAsked) ?? false)) {
      await prefs.setBool(_prefFolderAsked, true);
      try {
        await IosFolderAccess.pickFolder();
      } catch (e) {
        debugPrint('Startup folder picker: $e');
      }
    }
  }
}
