import 'package:drift/drift.dart';

import '../../models/change_operation.dart';
import '../../models/device_models.dart';
import '../app_database.dart';
import '../tables/tables.dart';

part 'files_dao.g.dart';

class ExistingFile {
  const ExistingFile({
    required this.id,
    required this.name,
    required this.size,
    required this.modifiedMs,
    required this.isDeleted,
  });
  final String id;
  final String name;
  final int size;
  final int modifiedMs;
  final bool isDeleted;
}

@DriftAccessor(tables: [Files, PendingChanges])
class FilesDao extends DatabaseAccessor<AppDatabase> with _$FilesDaoMixin {
  FilesDao(super.attachedDatabase);

  /// Light-weight snapshot used by the scanner diff (no full rows loaded).
  Future<Map<String, ExistingFile>> loadExisting(String deviceUuid, String group) async {
    final rows = await customSelect(
      'SELECT id, source_key, file_name, size_bytes, modified_at, is_deleted '
      'FROM files WHERE device_uuid = ? AND source_group = ?',
      variables: [Variable.withString(deviceUuid), Variable.withString(group)],
      readsFrom: {files},
    ).get();
    return {
      for (final r in rows)
        r.read<String>('source_key'): ExistingFile(
          id: r.read<String>('id'),
          name: r.read<String>('file_name'),
          size: r.read<int>('size_bytes'),
          modifiedMs: r.read<int>('modified_at') * 1000,
          isDeleted: r.read<int>('is_deleted') != 0,
        ),
    };
  }

  /// Applies one page of scan results atomically, including pending changes.
  Future<void> applyPage({
    required String deviceUuid,
    List<FilesCompanion> inserts = const [],
    Map<String, FilesCompanion> updates = const {},
    List<String> deletedIds = const [],
  }) {
    return transaction(() async {
      final ops = <String, String>{};
      if (inserts.isNotEmpty) {
        await batch((b) => b.insertAll(files, inserts, mode: InsertMode.insertOrIgnore));
        for (final c in inserts) {
          ops[c.id.value] = ChangeOp.create;
        }
      }
      if (updates.isNotEmpty) {
        await batch((b) {
          updates.forEach((id, c) {
            b.update(files, c, where: (t) => t.id.equals(id));
          });
        });
        for (final id in updates.keys) {
          ops[id] = ChangeOp.update;
        }
      }
      if (deletedIds.isNotEmpty) {
        final now = DateTime.now();
        await batch((b) {
          for (final id in deletedIds) {
            b.update(
              files,
              FilesCompanion(
                isDeleted: const Value(true),
                syncStatus: const Value('pending'),
                updatedAt: Value(now),
              ),
              where: (t) => t.id.equals(id),
            );
          }
        });
        for (final id in deletedIds) {
          ops[id] = ChangeOp.delete;
        }
      }
      await attachedDatabase.pendingDao.enqueueMany(deviceUuid, ops);
    });
  }

  Stream<List<FileEntity>> watchFiles({
    required String deviceUuid,
    String? category,
    int? minSize,
    required int limit,
  }) {
    final q = select(files)
      ..where((t) {
        Expression<bool> e = t.deviceUuid.equals(deviceUuid) & t.isDeleted.equals(false);
        if (category != null) e = e & t.category.equals(category);
        if (minSize != null) e = e & t.sizeBytes.isBiggerOrEqualValue(minSize);
        return e;
      })
      ..orderBy([
        (t) => minSize != null
            ? OrderingTerm.desc(t.sizeBytes)
            : OrderingTerm.desc(t.modifiedAt),
      ])
      ..limit(limit);
    return q.watch();
  }

  Stream<IndexStats> watchIndexStats(String deviceUuid) {
    return customSelect(
      'SELECT COUNT(*) AS c, COALESCE(SUM(size_bytes), 0) AS s FROM files '
      'WHERE device_uuid = ? AND is_deleted = 0',
      variables: [Variable.withString(deviceUuid)],
      readsFrom: {files},
    ).watch().map((rows) {
      final r = rows.first;
      return IndexStats(r.read<int>('c'), r.read<int>('s'));
    });
  }

  Stream<List<CategoryStat>> watchCategoryStats(String deviceUuid) {
    return customSelect(
      'SELECT category, COUNT(*) AS c, COALESCE(SUM(size_bytes), 0) AS s FROM files '
      'WHERE device_uuid = ? AND is_deleted = 0 GROUP BY category ORDER BY s DESC',
      variables: [Variable.withString(deviceUuid)],
      readsFrom: {files},
    ).watch().map((rows) => [
          for (final r in rows)
            CategoryStat(r.read<String>('category'), r.read<int>('c'), r.read<int>('s')),
        ]);
  }
}
