import 'package:drift/drift.dart';

import '../../models/change_operation.dart';
import '../app_database.dart';
import '../tables/tables.dart';

part 'pending_dao.g.dart';

class BatchItem {
  const BatchItem(this.pending, this.file);
  final PendingChangeEntity pending;
  final FileEntity file;
}

@DriftAccessor(tables: [PendingChanges, Files])
class PendingDao extends DatabaseAccessor<AppDatabase> with _$PendingDaoMixin {
  PendingDao(super.attachedDatabase);

  /// Coalesces changes: one pending row per file (see [ChangeOp.merge]).
  Future<void> enqueueMany(String deviceUuid, Map<String, String> ops) async {
    if (ops.isEmpty) return;
    final ids = ops.keys.toList();
    final now = DateTime.now();
    for (var i = 0; i < ids.length; i += 500) {
      final chunk = ids.sublist(i, i + 500 > ids.length ? ids.length : i + 500);
      final existing = await (select(pendingChanges)..where((t) => t.fileId.isIn(chunk))).get();
      final byFile = {for (final e in existing) e.fileId: e};
      final inserts = <PendingChangesCompanion>[];
      final updates = <PendingChangeEntity, String>{};
      for (final id in chunk) {
        final cur = byFile[id];
        final op = ops[id]!;
        if (cur == null) {
          inserts.add(PendingChangesCompanion.insert(
            fileId: id,
            deviceUuid: deviceUuid,
            operation: op,
            createdAt: now,
          ));
        } else {
          updates[cur] = ChangeOp.merge(cur.operation, op);
        }
      }
      await batch((b) {
        if (inserts.isNotEmpty) b.insertAll(pendingChanges, inserts);
        updates.forEach((cur, merged) {
          b.update(
            pendingChanges,
            PendingChangesCompanion(
              operation: Value(merged),
              version: Value(cur.version + 1),
              retryCount: const Value(0),
              lastError: const Value(null),
            ),
            where: (t) => t.id.equals(cur.id),
          );
        });
      });
    }
  }

  Future<int> countPending(String deviceUuid) async {
    final c = pendingChanges.id.count();
    final q = selectOnly(pendingChanges)
      ..addColumns([c])
      ..where(pendingChanges.deviceUuid.equals(deviceUuid));
    return (await q.map((r) => r.read(c)).getSingle()) ?? 0;
  }

  Stream<int> watchPendingCount(String deviceUuid) {
    final c = pendingChanges.id.count();
    final q = selectOnly(pendingChanges)
      ..addColumns([c])
      ..where(pendingChanges.deviceUuid.equals(deviceUuid));
    return q.map((r) => r.read(c) ?? 0).watchSingle();
  }

  Future<List<BatchItem>> nextBatch(String deviceUuid, int limit, int maxRetries) async {
    final q = select(pendingChanges).join([
      innerJoin(files, files.id.equalsExp(pendingChanges.fileId)),
    ])
      ..where(pendingChanges.deviceUuid.equals(deviceUuid) &
          pendingChanges.retryCount.isSmallerThanValue(maxRetries))
      ..orderBy([OrderingTerm.asc(pendingChanges.id)])
      ..limit(limit);
    final rows = await q.get();
    return [
      for (final r in rows) BatchItem(r.readTable(pendingChanges), r.readTable(files)),
    ];
  }

  /// Only items whose pending version is unchanged are removed. Tombstones
  /// are purged only after the server acknowledged them.
  Future<void> acknowledge(List<BatchItem> items) {
    return transaction(() async {
      for (final it in items) {
        final n = await (delete(pendingChanges)
              ..where((t) => t.id.equals(it.pending.id) & t.version.equals(it.pending.version)))
            .go();
        if (n == 0) continue;
        if (it.file.isDeleted) {
          await (delete(files)
                ..where((t) => t.id.equals(it.file.id) & t.isDeleted.equals(true)))
              .go();
        } else {
          await (update(files)..where((t) => t.id.equals(it.file.id)))
              .write(const FilesCompanion(syncStatus: Value('synced')));
        }
      }
    });
  }

  Future<void> markFailed(List<BatchItem> items, String error, int maxRetries) {
    return transaction(() async {
      for (final it in items) {
        await customUpdate(
          'UPDATE pending_changes SET retry_count = retry_count + 1, last_error = ? '
          'WHERE id = ? AND version = ?',
          variables: [
            Variable.withString(error.length > 400 ? error.substring(0, 400) : error),
            Variable.withInt(it.pending.id),
            Variable.withInt(it.pending.version),
          ],
          updates: {pendingChanges},
        );
      }
      await customUpdate(
        "UPDATE files SET sync_status = 'failed' WHERE id IN "
        '(SELECT file_id FROM pending_changes WHERE retry_count >= ?)',
        variables: [Variable.withInt(maxRetries)],
        updates: {files},
      );
    });
  }

  /// Used by manual sync: give permanently failed items another chance.
  Future<void> resetFailed(String deviceUuid) async {
    await customUpdate(
      'UPDATE pending_changes SET retry_count = 0 WHERE device_uuid = ?',
      variables: [Variable.withString(deviceUuid)],
      updates: {pendingChanges},
    );
  }

  /// Server reports it has no objects for this device: queue every live file.
  Future<void> requeueAll(String deviceUuid) async {
    final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    await customStatement(
      'INSERT OR IGNORE INTO pending_changes '
      '(file_id, device_uuid, operation, created_at, retry_count, version) '
      "SELECT id, device_uuid, 'CREATE', ?, 0, 1 FROM files "
      'WHERE device_uuid = ? AND is_deleted = 0',
      [nowSec, deviceUuid],
    );
    await customStatement(
      "UPDATE files SET sync_status = 'pending' WHERE device_uuid = ? AND is_deleted = 0 "
      'AND id IN (SELECT file_id FROM pending_changes)',
      [deviceUuid],
    );
  }

  Future<void> cleanOrphans() async {
    await customStatement(
      'DELETE FROM pending_changes WHERE file_id NOT IN (SELECT id FROM files)',
    );
  }
}
