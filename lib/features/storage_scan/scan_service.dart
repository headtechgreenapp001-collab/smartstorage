
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/classifier.dart';
import '../../data/database/app_database.dart';
import '../../data/database/daos/files_dao.dart';
import '../../data/models/scanned_file.dart';
import '../../platform/android/storage_bridge.dart';
import '../../platform/ios/ios_photo_scanner.dart';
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

class ScanService {
  ScanService({
    required this.db,
    required this.bridge,
    required this.identity,
    this.onProgress,
    IosPhotoScanner? iosScanner,
  }) : iosScanner = iosScanner ?? IosPhotoScanner();

  final AppDatabase db;
  final StorageBridge bridge;
  final IosPhotoScanner iosScanner;
  final DeviceIdentityService identity;
  final void Function(int scanned)? onProgress;

  static const _uuid = Uuid();

  Future<ScanOutcome?> run(ScanType type) async {
    if (!await db.stateDao.tryLock(
      'scan',
      const Duration(minutes: 30),
    )) {
      return null;
    }

    final sw = Stopwatch()..start();

    try {
      final me = await identity.getOrCreate();

      await db.stateDao.updateScanState(
        const ScanStatesCompanion(
          scanStatus: Value('scanning'),
        ),
      );

      final c = _Counters();

      var anyScanned = false;
      var mediaScanned = false;
      int? generation;

      if (Platform.isIOS) {
        // iOS: scan Photos library using Photo Manager.
        // Do not call the Android Kotlin MethodChannel here.
        await _scanIosPhotos(me.uuid, c);
        anyScanned = true;
      } else if (Platform.isAndroid) {
        // Android: preserve existing MediaStore and SAF workflow.
        final perm = await bridge.permissionState();
        final folders = await bridge.persistedFolders();

        if (!perm.hasMediaAccess && folders.isEmpty) {
          await db.stateDao.updateScanState(
            const ScanStatesCompanion(
              scanStatus: Value('idle'),
            ),
          );
          return null;
        }

        // Capture generation before scanning.
        generation = perm.hasMediaAccess
            ? await bridge.mediaGeneration()
            : null;

        if (perm.hasMediaAccess) {
          await _scanMediaStore(me.uuid, c);
          mediaScanned = true;
          anyScanned = true;
        }

        for (final folder in folders) {
          try {
            await _scanFolder(me.uuid, folder, c);
            anyScanned = true;
          } on PlatformException catch (e) {
            // Lost SAF permission is not deletion.
            if (e.code != 'permission_lost') rethrow;
          }
        }
      } else {
        throw UnsupportedError(
          'Scanning is supported only on Android and iOS.',
        );
      }

      if (!anyScanned) {
        await db.stateDao.updateScanState(
          const ScanStatesCompanion(
            scanStatus: Value('idle'),
          ),
        );
        return null;
      }

      final now = DateTime.now();
      final live = await _liveCount(me.uuid);

      await db.stateDao.updateScanState(
        ScanStatesCompanion(
          scanStatus: const Value('idle'),
          initialScanCompleted: const Value(true),
          lastFullScanAt: type == ScanType.full
              ? Value(now)
              : const Value.absent(),
          lastIncrementalScanAt: type == ScanType.reconcile
              ? Value(now)
              : const Value.absent(),
          lastReconciliationAt: Value(now),
          mediaGeneration: mediaScanned
              ? Value(generation)
              : const Value.absent(),
        ),
      );

      sw.stop();

      await db.stateDao.addScanHistory(
        ScanHistoriesCompanion.insert(
          scanType: type.name,
          totalFiles: live,
          addedFiles: c.added,
          updatedFiles: c.updated,
          removedFiles: c.removed,
          scanDurationMs: sw.elapsedMilliseconds,
          scanDate: now,
        ),
      );

      return ScanOutcome(
        total: live,
        added: c.added,
        updated: c.updated,
        removed: c.removed,
        duration: sw.elapsed,
      );
    } catch (_) {
      await db.stateDao.updateScanState(
        const ScanStatesCompanion(
          scanStatus: Value('failed'),
        ),
      );
      rethrow;
    } finally {
      await db.stateDao.unlock('scan');
      onProgress?.call(0);
    }
  }

  // iOS Photos metadata scan.
  Future<void> _scanIosPhotos(
      String uuid,
      _Counters c,
      ) async {
    final items = await iosScanner.scan(
      onProgress: (count) {
        onProgress?.call(count);
      },
    );

    final existing = await db.filesDao.loadExisting(
      uuid,
      'ios_photos',
    );

    final seen = <String>{};

    for (var i = 0; i < items.length; i += AppConstants.scanPageSize) {
      final end = (i + AppConstants.scanPageSize) > items.length
          ? items.length
          : i + AppConstants.scanPageSize;

      final page = items.sublist(i, end);

      await _processItems(
        uuid,
        'ios_photos',
        page,
        existing,
        seen,
        c,
      );

      c.scanned += page.length;
      onProgress?.call(c.scanned);
    }

    // IMPORTANT:
    // Do not mark missing iOS Photos assets as deleted.
    // Limited Photos access may hide assets that still exist.
  }

  Future<int> _liveCount(String uuid) async {
    final row = await db.customSelect(
      'SELECT COUNT(*) AS c FROM files '
          'WHERE device_uuid = ? AND is_deleted = 0',
      variables: [
        Variable.withString(uuid),
      ],
    ).getSingle();

    return row.read<int>('c');
  }

  // Existing Android MediaStore scanner.
  Future<void> _scanMediaStore(
      String uuid,
      _Counters c,
      ) async {
    final existing = await db.filesDao.loadExisting(
      uuid,
      'mediastore',
    );

    final seen = <String>{};
    var after = 0;

    while (true) {
      final page = await bridge.queryMedia(
        afterId: after,
        limit: AppConstants.scanPageSize,
      );

      await _processItems(
        uuid,
        'mediastore',
        page.items,
        existing,
        seen,
        c,
      );

      c.scanned += page.items.length;
      onProgress?.call(c.scanned);

      if (page.done) break;

      after = page.lastId;
    }

    await _processDeletions(
      uuid,
      existing,
      seen,
      c,
    );
  }

  // Existing Android SAF folder scanner.
  Future<void> _scanFolder(
      String uuid,
      String treeUri,
      _Counters c,
      ) async {
    final items = await bridge.scanFolder(treeUri);

    final existing = await db.filesDao.loadExisting(
      uuid,
      treeUri,
    );

    final seen = <String>{};

    for (var i = 0; i < items.length; i += AppConstants.scanPageSize) {
      final end = (i + AppConstants.scanPageSize) > items.length
          ? items.length
          : i + AppConstants.scanPageSize;

      await _processItems(
        uuid,
        treeUri,
        items.sublist(i, end),
        existing,
        seen,
        c,
      );

      c.scanned += end - i;
      onProgress?.call(c.scanned);
    }

    await _processDeletions(
      uuid,
      existing,
      seen,
      c,
    );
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

      final modified = DateTime.fromMillisecondsSinceEpoch(
        modSec * 1000,
      );

      final ext = f.extension;

      final cat = classifyFile(
        mime: f.mime,
        extension: ext,
        mediaType: f.mediaType,
      ).name;

      final fingerprint = '${f.sizeBytes}:$modSec:${f.name}';

      final ex = existing[f.sourceKey];

      if (ex == null) {
        inserts.add(
          FilesCompanion.insert(
            id: _uuid.v5(
              Namespace.url.value,
              '$uuid|${f.sourceKey}',
            ),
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
          ),
        );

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
    }

    if (inserts.isNotEmpty || updates.isNotEmpty) {
      await db.filesDao.applyPage(
        deviceUuid: uuid,
        inserts: inserts,
        updates: updates,
      );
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
        if (!e.value.isDeleted && !seen.contains(e.key))
          e.value.id,
    ];

    if (missing.isEmpty) return;

    // Safety net: avoid mass deletion if access was lost.
    if (live > 20 && seen.length < live * 0.1) {
      return;
    }

    for (var i = 0; i < missing.length; i += AppConstants.maxBatchSize) {
      final end = (i + AppConstants.maxBatchSize) > missing.length
          ? missing.length
          : i + AppConstants.maxBatchSize;

      await db.filesDao.applyPage(
        deviceUuid: uuid,
        deletedIds: missing.sublist(i, end),
      );
    }

    c.removed += missing.length;
  }
}
