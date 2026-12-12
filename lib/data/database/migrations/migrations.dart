import 'package:drift/drift.dart';

import '../app_database.dart';

/// Schema version history:
///  1 - initial schema.
MigrationStrategy buildMigration(AppDatabase db) {
  return MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      // Add stepwise migrations here, e.g.
      // if (from < 2) { await m.addColumn(db.files, db.files.someColumn); }
    },
    beforeOpen: (details) async {
      await db.customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
