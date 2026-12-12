// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'files_dao.dart';

// ignore_for_file: type=lint
mixin _$FilesDaoMixin on DatabaseAccessor<AppDatabase> {
  $FilesTable get files => attachedDatabase.files;
  $PendingChangesTable get pendingChanges => attachedDatabase.pendingChanges;
  FilesDaoManager get managers => FilesDaoManager(this);
}

class FilesDaoManager {
  final _$FilesDaoMixin _db;
  FilesDaoManager(this._db);
  $$FilesTableTableManager get files =>
      $$FilesTableTableManager(_db.attachedDatabase, _db.files);
  $$PendingChangesTableTableManager get pendingChanges =>
      $$PendingChangesTableTableManager(
          _db.attachedDatabase, _db.pendingChanges);
}
