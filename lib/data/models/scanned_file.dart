/// Raw metadata coming from the Kotlin scanner (never contains file content).
class ScannedFile {
  const ScannedFile({
    required this.sourceKey,
    required this.source,
    required this.name,
    required this.sizeBytes,
    required this.modifiedMs,
    required this.contentUri,
    this.mime,
    this.mediaType,
    this.path,
  });

  final String sourceKey;
  final String source; // 'mediastore' | 'saf'
  final String name;
  final int sizeBytes;
  final int modifiedMs;
  final String contentUri;
  final String? mime;
  final int? mediaType;
  final String? path;

  factory ScannedFile.fromMap(Map<dynamic, dynamic> m) => ScannedFile(
        sourceKey: m['key'] as String,
        source: m['source'] as String,
        name: (m['name'] as String?) ?? 'unknown',
        sizeBytes: (m['size'] as num?)?.toInt() ?? 0,
        modifiedMs: (m['modifiedMs'] as num?)?.toInt() ?? 0,
        contentUri: m['uri'] as String,
        mime: m['mime'] as String?,
        mediaType: (m['mediaType'] as num?)?.toInt(),
        path: m['path'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'key': sourceKey,
        'source': source,
        'name': name,
        'size': sizeBytes,
        'modifiedMs': modifiedMs,
        'uri': contentUri,
        'mime': mime,
        'mediaType': mediaType,
        'path': path,
      };

  factory ScannedFile.fromJson(Map<String, dynamic> j) => ScannedFile.fromMap(j);
  Map<String, dynamic> toJson() => toMap();

  String get extension {
    final i = name.lastIndexOf('.');
    if (i <= 0 || i == name.length - 1) return '';
    final e = name.substring(i + 1).toLowerCase();
    return e.length > 16 ? '' : e.replaceAll(RegExp(r'[^a-z0-9]'), '');
  }
}
