import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/tables.dart';

part 'state_dao.g.dart';

@DriftAccessor(tables: [DeviceInfos, ScanStates, ScanHistories, SyncHistories, LockRows])
class StateDao extends DatabaseAccessor<AppDatabase> with _$StateDaoMixin {
  StateDao(super.attachedDatabase);

  // ---- DeviceInfo ----
  Future<void> ensureDeviceInfo(String uuid, String platform, String appVersion) async {
    await into(deviceInfos).insert(
      DeviceInfosCompanion.insert(deviceUuid: uuid, platform: platform, appVersion: appVersion),
      mode: InsertMode.insertOrIgnore,
    );
    await (update(deviceInfos)..where((t) => t.deviceUuid.equals(uuid)))
        .write(DeviceInfosCompanion(appVersion: Value(appVersion)));
  }

  Future<DeviceInfoEntity?> getDeviceInfo(String uuid) =>
      (select(deviceInfos)..where((t) => t.deviceUuid.equals(uuid))).getSingleOrNull();

  Stream<DeviceInfoEntity?> watchDeviceInfo(String uuid) =>
      (select(deviceInfos)..where((t) => t.deviceUuid.equals(uuid))).watchSingleOrNull();

  Future<void> updateDeviceInfo(String uuid, DeviceInfosCompanion c) =>
      (update(deviceInfos)..where((t) => t.deviceUuid.equals(uuid))).write(c);

  // ---- ScanState ----
  Future<ScanStateEntity> getScanState() async {
    await into(scanStates).insert(
      const ScanStatesCompanion(id: Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
    return (select(scanStates)..where((t) => t.id.equals(1))).getSingle();
  }

  Stream<ScanStateEntity?> watchScanState() =>
      (select(scanStates)..where((t) => t.id.equals(1))).watchSingleOrNull();

  Future<void> updateScanState(ScanStatesCompanion c) async {
    await getScanState();
    await (update(scanStates)..where((t) => t.id.equals(1))).write(c);
  }

  // ---- Histories ----
  Future<void> addScanHistory(ScanHistoriesCompanion c) => into(scanHistories).insert(c);

  Stream<List<ScanHistoryEntity>> watchScanHistory({int limit = 50}) =>
      (select(scanHistories)
            ..orderBy([(t) => OrderingTerm.desc(t.scanDate)])
            ..limit(limit))
          .watch();

  Future<int> startSyncHistory(String uuid, DateTime startedAt) => into(syncHistories).insert(
        SyncHistoriesCompanion.insert(
          deviceUuid: uuid,
          syncStartedAt: startedAt,
          syncStatus: 'running',
        ),
      );

  Future<void> finishSyncHistory(
    int id, {
    required String status,
    required int sent,
    required int acked,
    String? error,
  }) =>
      (update(syncHistories)..where((t) => t.id.equals(id))).write(
        SyncHistoriesCompanion(
          syncCompletedAt: Value(DateTime.now()),
          syncStatus: Value(status),
          objectsSent: Value(sent),
          objectsAcknowledged: Value(acked),
          errorMessage: Value(error),
        ),
      );

  Stream<SyncHistoryEntity?> watchLatestSync() =>
      (select(syncHistories)
            ..orderBy([(t) => OrderingTerm.desc(t.id)])
            ..limit(1))
          .watchSingleOrNull();

  // ---- Locks ----
  Future<bool> tryLock(String name, Duration ttl) {
    return transaction(() async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final row = await (select(lockRows)..where((t) => t.name.equals(name))).getSingleOrNull();
      if (row != null && row.expiresAtMs > now) return false;
      await into(lockRows).insertOnConflictUpdate(
        LockRowsCompanion(
          name: Value(name),
          expiresAtMs: Value(now + ttl.inMilliseconds),
        ),
      );
      return true;
    });
  }

  Future<void> unlock(String name) =>
      (delete(lockRows)..where((t) => t.name.equals(name))).go();
}
