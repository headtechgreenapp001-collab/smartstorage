import 'scanned_file.dart';

class PermissionState {
  const PermissionState({
    required this.sdk,
    required this.anyMedia,
    required this.allMedia,
    required this.allFiles,
  });

  final int sdk;
  final bool anyMedia;
  final bool allMedia;
  final bool allFiles;

  static const unknown =
      PermissionState(sdk: 0, anyMedia: false, allMedia: false, allFiles: false);

  bool get hasMediaAccess => anyMedia || allFiles;

  String get accessMode {
    if (allFiles) return 'All files access';
    if (allMedia) return 'Media access';
    if (anyMedia) return 'Partial media access';
    return 'No access';
  }

  factory PermissionState.fromMap(Map<dynamic, dynamic> m) => PermissionState(
        sdk: (m['sdk'] as num?)?.toInt() ?? 0,
        anyMedia: m['anyMedia'] == true,
        allMedia: m['allMedia'] == true,
        allFiles: m['allFiles'] == true,
      );
}

class StorageStats {
  const StorageStats({required this.totalBytes, required this.freeBytes});
  final int totalBytes;
  final int freeBytes;
  int get usedBytes => totalBytes - freeBytes;
}

class MediaPage {
  const MediaPage({required this.items, required this.lastId, required this.done});
  final List<ScannedFile> items;
  final int lastId;
  final bool done;
}

class IndexStats {
  const IndexStats(this.count, this.totalBytes);
  final int count;
  final int totalBytes;
}

class CategoryStat {
  const CategoryStat(this.category, this.count, this.totalBytes);
  final String category;
  final int count;
  final int totalBytes;
}
