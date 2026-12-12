import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/classifier.dart';
import '../../data/database/app_database.dart';
import '../../data/database/daos/files_dao.dart';
import '../../data/models/scanned_file.dart';
import '../../platform/android/storage_bridge.dart';
import '../device_identity/device_identity_service.dart';

enum ScanType { full, reconcile }

class ScanOutcome {
  const ScanOutcome({
    required this.total,
    required this.added,
    required this.updated,
    required this.removed,
    required this.duration,
  });
  final int total;
  final int added;
  final int updated;
  final int removed;
  final Duration duration;
}

class _Counters {
  int scanned = 0;
  int added = 0;
  int updated = 0;
  int removed = 0;
}

/// Metadata-only scanner/diff engine. It lists files through the Kotlin
/// bridge, compares with SQLite and writes ONLY new/changed/removed records
/// (plus their pending changes). It never reads file content and never hashes.
class ScanService {
  ScanService({
    required this.db,
    required this.bridge,
    required this.identity,
    this.onProgress,
  });

  final AppDatabase db;
  final StorageBridge bridge;
  final DeviceIdentityService identity;
  final void Function(int scanned)? onProgress;
  static const _uuid = Uuid();

  /// Returns null if a scan is already running or there was no access.
  Future<ScanOutcome?> run(ScanType type) async {
    if (!await db.stateDao.tryLock('scan', const Duration(minutes: 30))) return null;
    final sw = Stopwatch()..start();
    try {
      final me = await identity.getOrCreate();
      final perm = await bridge.permissionState();
      final folders = await bridge.persistedFolders();
      if (!perm.hasMediaAccess && folders.isEmpty) return null;

      // Capture generation BEFORE scanning so changes made during the scan
      // are detected on the next launch.
      final generation = perm.hasMediaAccess ? await bridge.mediaGeneration() : null;
      await db.stateDao.updateScanState(const ScanStatesCompanion(scanStatus: Value('scanning')));

      final c = _Counters();
      var mediaScanned = false;
      var anyScanned = false;

      if (perm.hasMediaAccess) {
        await _scanMediaStore(me.uuid, c);
        mediaScanned = true;
        anyScanned = true;
      }
      for (final f in folders) {
        try {
          await _scanFolder(me.uuid, f, c);
          anyScanned = true;
        } on PlatformException catch (e) {
          // Lost grant is NOT deletion: skip this folder, keep its records.
          if (e.code != 'permission_lost') rethrow;
        }
      }
      if (!anyScanned) {
        await db.stateDao.updateScanState(const ScanStatesCompanion(scanStatus: Value('idle')));
        return null;
      }

      final now = DateTime.now();
      final live = await _liveCount(me.uuid);
      await db.stateDao.updateScanState(ScanStatesCompanion(
        scanStatus: const Value('idle'),
        initialScanCompleted: const Value(true),
        lastFullScanAt: type == ScanType.full ? Value(now) : const Value.absent(),
        lastIncrementalScanAt: type == ScanType.reconcile ? Value(now) : const Value.absent(),
        lastReconciliationAt: Value(now),
        mediaGeneration: mediaScanned ? Value(generation) : const Value.absent(),
      ));
      sw.stop();
      await db.stateDao.addScanHistory(ScanHistoriesCompanion.insert(
        scanType: type.name,
        totalFiles: live,
        addedFiles: c.added,
        updatedFiles: c.updated,
        removedFiles: c.removed,
        scanDurationMs: sw.elapsedMilliseconds,
        scanDate: now,
      ));
      return ScanOutcome(
        total: live,
        added: c.added,
        updated: c.updated,
        removed: c.removed,
        duration: sw.elapsed,
      );
    } catch (_) {
      await db.stateDao.updateScanState(const ScanStatesCompanion(scanStatus: Value('failed')));
      rethrow;
    } finally {
      await db.stateDao.unlock('scan');
      onProgress?.call(0);
    }
  }

  Future<int> _liveCount(String uuid) async {
    final row = await db
        .customSelect(
          'SELECT COUNT(*) AS c FROM files WHERE device_uuid = ? AND is_deleted = 0',
          variables: [Variable.withString(uuid)],
        )
        .getSingle();
    return row.read<int>('c');
  }

  Future<void> _scanMediaStore(String uuid, _Counters c) async {
    final existing = await db.filesDao.loadExisting(uuid, 'mediastore');
    final seen = <String>{};
    var after = 0;
    while (true) {
      final page = await bridge.queryMedia(afterId: after, limit: AppConstants.scanPageSize);
      await _processItems(uuid, 'mediastore', page.items, existing, seen, c);
      c.scanned += page.items.length;
      onProgress?.call(c.scanned);
      if (page.done) break;
      after = page.lastId;
    }
    await _processDeletions(uuid, existing, seen, c);
  }

  Future<void> _scanFolder(String uuid, String treeUri, _Counters c) async {
    final items = await bridge.scanFolder(treeUri); // throws permission_lost
    final existing = await db.filesDao.loadExisting(uuid, treeUri);
    final seen = <String>{};
    for (var i = 0; i < items.length; i += AppConstants.scanPageSize) {
      final end = i + AppConstants.scanPageSize > items.length
          ? items.length
          : i + AppConstants.scanPageSize;
      await _processItems(uuid, treeUri, items.sublist(i, end), existing, seen, c);
      c.scanned += end - i;
      onProgress?.call(c.scanned);
    }
    await _processDeletions(uuid, existing, seen, c);
  }

  Future<void> _processItems(
    String uuid,
    String group,
    List<ScannedFile> items,
    Map<String, ExistingFile> existing,
    Set<String> seen,
    _Counters c,
  ) async {
    if (items.isEmpty) return;
    final now = DateTime.now();
    final inserts = <FilesCompanion>[];
    final updates = <String, FilesCompanion>{};

    for (final f in items) {
      seen.add(f.sourceKey);
      final modSec = f.modifiedMs ~/ 1000;
      final modified = DateTime.fromMillisecondsSinceEpoch(modSec * 1000);
      final ext = f.extension;
      final cat = classifyFile(mime: f.mime, extension: ext, mediaType: f.mediaType).name;
      final fingerprint = '${f.sizeBytes}:$modSec:${f.name}';
      final ex = existing[f.sourceKey];

      if (ex == null) {
        inserts.add(FilesCompanion.insert(
          id: _uuid.v5(Namespace.url.value, '$uuid|${f.sourceKey}'),
          deviceUuid: uuid,
          sourceKey: f.sourceKey,
          sourceGroup: group,
          fileName: f.name,
          extension: ext,
          sizeBytes: f.sizeBytes,
          category: cat,
          contentUri: f.contentUri,
          accessiblePath: Value(f.path),
          modifiedAt: modified,
          indexedAt: now,
          updatedAt: now,
          accessSource: f.source,
          contentFingerprint: Value(fingerprint),
        ));
        c.added++;
      } else if (ex.isDeleted ||
          ex.size != f.sizeBytes ||
          ex.modifiedMs != modSec * 1000 ||
          ex.name != f.name) {
        updates[ex.id] = FilesCompanion(
          fileName: Value(f.name),
          extension: Value(ext),
          sizeBytes: Value(f.sizeBytes),
          category: Value(cat),
          contentUri: Value(f.contentUri),
          accessiblePath: Value(f.path),
          modifiedAt: Value(modified),
          updatedAt: Value(now),
          isAvailable: const Value(true),
          isDeleted: const Value(false),
          syncStatus: const Value('pending'),
          contentFingerprint: Value(fingerprint),
        );
        c.updated++;
      }
      // unchanged -> no write at all
    }

    if (inserts.isNotEmpty || updates.isNotEmpty) {
      await db.filesDao.applyPage(deviceUuid: uuid, inserts: inserts, updates: updates);
    }
  }

  Future<void> _processDeletions(
    String uuid,
    Map<String, ExistingFile> existing,
    Set<String> seen,
    _Counters c,
  ) async {
    final live = existing.values.where((e) => !e.isDeleted).length;
    final missing = [
      for (final e in existing.entries)
        if (!e.value.isDeleted && !seen.contains(e.key)) e.value.id,
    ];
    if (missing.isEmpty) return;
    // Safety net: if (almost) everything vanished it is far more likely that
    // access was lost than that the user deleted everything. Never emit
    // tombstones in that case.
    if (live > 20 && seen.length < live * 0.1) return;

    for (var i = 0; i < missing.length; i += AppConstants.maxBatchSize) {
      final end = i + AppConstants.maxBatchSize > missing.length
          ? missing.length
          : i + AppConstants.maxBatchSize;
      await db.filesDao.applyPage(deviceUuid: uuid, deletedIds: missing.sublist(i, end));
    }
    c.removed += missing.length;
  }
}
