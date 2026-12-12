// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_dao.dart';

// ignore_for_file: type=lint
mixin _$StateDaoMixin on DatabaseAccessor<AppDatabase> {
  $DeviceInfosTable get deviceInfos => attachedDatabase.deviceInfos;
  $ScanStatesTable get scanStates => attachedDatabase.scanStates;
  $ScanHistoriesTable get scanHistories => attachedDatabase.scanHistories;
  $SyncHistoriesTable get syncHistories => attachedDatabase.syncHistories;
  $LockRowsTable get lockRows => attachedDatabase.lockRows;
  StateDaoManager get managers => StateDaoManager(this);
}

class StateDaoManager {
  final _$StateDaoMixin _db;
  StateDaoManager(this._db);
  $$DeviceInfosTableTableManager get deviceInfos =>
      $$DeviceInfosTableTableManager(_db.attachedDatabase, _db.deviceInfos);
  $$ScanStatesTableTableManager get scanStates =>
      $$ScanStatesTableTableManager(_db.attachedDatabase, _db.scanStates);
  $$ScanHistoriesTableTableManager get scanHistories =>
      $$ScanHistoriesTableTableManager(_db.attachedDatabase, _db.scanHistories);
  $$SyncHistoriesTableTableManager get syncHistories =>
      $$SyncHistoriesTableTableManager(_db.attachedDatabase, _db.syncHistories);
  $$LockRowsTableTableManager get lockRows =>
      $$LockRowsTableTableManager(_db.attachedDatabase, _db.lockRows);
}
