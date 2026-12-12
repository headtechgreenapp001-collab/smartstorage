// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_dao.dart';

// ignore_for_file: type=lint
mixin _$PendingDaoMixin on DatabaseAccessor<AppDatabase> {
  $PendingChangesTable get pendingChanges => attachedDatabase.pendingChanges;
  $FilesTable get files => attachedDatabase.files;
  PendingDaoManager get managers => PendingDaoManager(this);
}

class PendingDaoManager {
  final _$PendingDaoMixin _db;
  PendingDaoManager(this._db);
  $$PendingChangesTableTableManager get pendingChanges =>
      $$PendingChangesTableTableManager(
          _db.attachedDatabase, _db.pendingChanges);
  $$FilesTableTableManager get files =>
      $$FilesTableTableManager(_db.attachedDatabase, _db.files);
}
