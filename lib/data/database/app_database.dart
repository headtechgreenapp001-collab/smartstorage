import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/files_dao.dart';
import 'daos/pending_dao.dart';
import 'daos/state_dao.dart';
import 'migrations/migrations.dart';
import 'tables/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    DeviceInfos,
    Files,
    PendingChanges,
    ScanStates,
    ScanHistories,
    SyncHistories,
    LockRows,
  ],
  daos: [FilesDao, PendingDao, StateDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => buildMigration(this);
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'smart_storage.sqlite'));
    return NativeDatabase(
      file,
      setup: (db) {
        // WAL + busy timeout: the UI isolate and the WorkManager isolate may
        // both open this file.
        db.execute('PRAGMA journal_mode = WAL;');
        db.execute('PRAGMA busy_timeout = 8000;');
        db.execute('PRAGMA synchronous = NORMAL;');
      },
    );
  });
}
