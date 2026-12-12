enum FileCategory { image, video, audio, document, archive, apk, other }

extension FileCategoryX on FileCategory {
  String get label => switch (this) {
        FileCategory.image => 'Images',
        FileCategory.video => 'Videos',
        FileCategory.audio => 'Audio',
        FileCategory.document => 'Documents',
        FileCategory.archive => 'Archives',
        FileCategory.apk => 'APK files',
        FileCategory.other => 'Other files',
      };
}

const _archiveExt = {'zip', 'rar', '7z', 'tar', 'gz', 'tgz', 'bz2', 'xz', 'zst', 'lz'};
const _docExt = {
  'pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'txt', 'rtf', 'odt',
  'ods', 'odp', 'csv', 'md', 'epub', 'mobi', 'html', 'htm', 'xml', 'json',
};
const _apkExt = {'apk', 'apks', 'xapk', 'apkm'};

/// Pure function: classifies from metadata only; never reads file content.
FileCategory classifyFile({String? mime, required String extension, int? mediaType}) {
  final ext = extension.toLowerCase();
  if (_apkExt.contains(ext) || mime == 'application/vnd.android.package-archive') {
    return FileCategory.apk;
  }
  final m = (mime ?? '').toLowerCase();
  if (m.startsWith('image/') || mediaType == 1) return FileCategory.image;
  if (m.startsWith('video/') || mediaType == 3) return FileCategory.video;
  if (m.startsWith('audio/') || mediaType == 2) return FileCategory.audio;
  if (_archiveExt.contains(ext) || m == 'application/zip' || m == 'application/x-rar-compressed') {
    return FileCategory.archive;
  }
  if (_docExt.contains(ext) || m == 'application/pdf' || m.startsWith('text/') || mediaType == 6) {
    return FileCategory.document;
  }
  return FileCategory.other;
}
