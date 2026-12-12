import 'package:drift/drift.dart';

@DataClassName('DeviceInfoEntity')
class DeviceInfos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get deviceUuid => text().unique()();
  TextColumn get platform => text()();
  TextColumn get appVersion => text()();
  DateTimeColumn get registeredAt => dateTime().nullable()();
  DateTimeColumn get lastApiCheckAt => dateTime().nullable()();
  DateTimeColumn get lastSuccessfulSyncAt => dateTime().nullable()();
  TextColumn get serverRegistrationStatus =>
      text().withDefault(const Constant('unregistered'))();
}

@DataClassName('FileEntity')
@TableIndex(name: 'idx_files_category', columns: {#category})
@TableIndex(name: 'idx_files_size', columns: {#sizeBytes})
@TableIndex(name: 'idx_files_sync', columns: {#syncStatus})
@TableIndex(name: 'idx_files_device_deleted', columns: {#deviceUuid, #isDeleted})
class Files extends Table {
  /// Stable ID: UUIDv5(deviceUuid | sourceKey). Never derived from the path.
  TextColumn get id => text()();
  TextColumn get deviceUuid => text()();
  TextColumn get sourceKey => text()();
  TextColumn get sourceGroup => text()();
  TextColumn get fileName => text()();
  TextColumn get extension => text()();
  IntColumn get sizeBytes => integer()();
  TextColumn get category => text()();
  TextColumn get contentUri => text()();
  TextColumn get accessiblePath => text().nullable()();
  DateTimeColumn get modifiedAt => dateTime()();
  DateTimeColumn get indexedAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get accessSource => text()();
  BoolColumn get isAvailable => boolean().withDefault(const Constant(true))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  /// Cheap metadata fingerprint (size:modified:name). NOT a content hash.
  TextColumn get contentFingerprint => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
        {deviceUuid, sourceKey},
      ];
}

@DataClassName('PendingChangeEntity')
@TableIndex(name: 'idx_pending_device', columns: {#deviceUuid})
class PendingChanges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fileId => text().unique()();
  TextColumn get deviceUuid => text()();
  TextColumn get operation => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  /// Bumped on every merge; an ACK only removes the row if the version is
  /// unchanged, so a change made during upload is never lost.
  IntColumn get version => integer().withDefault(const Constant(1))();
}

@DataClassName('ScanStateEntity')
class ScanStates extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get initialScanCompleted =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastFullScanAt => dateTime().nullable()();
  DateTimeColumn get lastIncrementalScanAt => dateTime().nullable()();
  DateTimeColumn get lastReconciliationAt => dateTime().nullable()();
  TextColumn get scanStatus => text().withDefault(const Constant('idle'))();
  TextColumn get permissionStatus => text().withDefault(const Constant('unknown'))();
  IntColumn get mediaGeneration => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ScanHistoryEntity')
class ScanHistories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get scanType => text()();
  IntColumn get totalFiles => integer()();
  IntColumn get addedFiles => integer()();
  IntColumn get updatedFiles => integer()();
  IntColumn get removedFiles => integer()();
  IntColumn get scanDurationMs => integer()();
  DateTimeColumn get scanDate => dateTime()();
}

@DataClassName('SyncHistoryEntity')
class SyncHistories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get deviceUuid => text()();
  DateTimeColumn get syncStartedAt => dateTime()();
  DateTimeColumn get syncCompletedAt => dateTime().nullable()();
  IntColumn get objectsSent => integer().withDefault(const Constant(0))();
  IntColumn get objectsAcknowledged => integer().withDefault(const Constant(0))();
  TextColumn get syncStatus => text()();
  TextColumn get errorMessage => text().nullable()();
}

/// Tiny cross-isolate mutex (foreground UI isolate vs. background worker).
@DataClassName('LockRowEntity')
class LockRows extends Table {
  TextColumn get name => text()();
  IntColumn get expiresAtMs => integer()();

  @override
  Set<Column> get primaryKey => {name};
}
