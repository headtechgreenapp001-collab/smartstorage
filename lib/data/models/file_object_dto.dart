import '../../core/constants/app_constants.dart';
import '../database/app_database.dart';

/// API DTO (what is sent to the PHP backend). Never contains file contents.
/// `location` is a device-specific reference (content URI) stored by the
/// server as opaque metadata only.
class FileObjectDto {
  const FileObjectDto({
    required this.id,
    required this.fileName,
    required this.extension,
    required this.sizeBytes,
    required this.category,
    required this.location,
    required this.modifiedAt,
    required this.indexedAt,
    required this.updatedAt,
    required this.isDeleted,
    required this.operation,
    this.schemaVersion = AppConstants.schemaVersion,
  });

  final String id;
  final String fileName;
  final String extension;
  final int sizeBytes;
  final String category;
  final String location;
  final DateTime modifiedAt;
  final DateTime indexedAt;
  final DateTime updatedAt;
  final bool isDeleted;
  final String operation;
  final int schemaVersion;

  factory FileObjectDto.fromEntity(FileEntity e, String operation) => FileObjectDto(
        id: e.id,
        fileName: e.fileName,
        extension: e.extension,
        sizeBytes: e.sizeBytes,
        category: e.category,
        location: e.contentUri,
        modifiedAt: e.modifiedAt,
        indexedAt: e.indexedAt,
        updatedAt: e.updatedAt,
        isDeleted: e.isDeleted,
        operation: operation,
      );

  factory FileObjectDto.fromJson(Map<String, dynamic> j) => FileObjectDto(
        id: j['id'] as String,
        fileName: j['file_name'] as String,
        extension: j['extension'] as String,
        sizeBytes: (j['size_bytes'] as num).toInt(),
        category: j['category'] as String,
        location: j['location'] as String,
        modifiedAt: DateTime.parse(j['modified_at'] as String),
        indexedAt: DateTime.parse(j['indexed_at'] as String),
        updatedAt: DateTime.parse(j['updated_at'] as String),
        isDeleted: j['is_deleted'] as bool,
        operation: j['operation'] as String,
        schemaVersion: (j['schema_version'] as num?)?.toInt() ?? 1,
      );

  factory FileObjectDto.fromMap(Map<String, dynamic> m) => FileObjectDto.fromJson(m);

  Map<String, dynamic> toJson() => {
        'id': id,
        'file_name': fileName,
        'extension': extension,
        'size_bytes': sizeBytes,
        'category': category,
        'location': location,
        'modified_at': modifiedAt.toUtc().toIso8601String(),
        'indexed_at': indexedAt.toUtc().toIso8601String(),
        'updated_at': updatedAt.toUtc().toIso8601String(),
        'is_deleted': isDeleted,
        'operation': operation,
        'schema_version': schemaVersion,
      };

  Map<String, dynamic> toMap() => toJson();
}
