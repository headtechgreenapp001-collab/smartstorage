import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../data/database/database_provider.dart';
import '../../data/models/device_models.dart';
import '../../platform/android/storage_bridge.dart';
import '../device_identity/device_identity_provider.dart';

final indexStatsProvider = StreamProvider<IndexStats>((ref) async* {
  final id = await ref.watch(deviceIdentityProvider.future);
  yield* ref.watch(databaseProvider).filesDao.watchIndexStats(id.uuid);
});

final categoryStatsProvider = StreamProvider<List<CategoryStat>>((ref) async* {
  final id = await ref.watch(deviceIdentityProvider.future);
  yield* ref.watch(databaseProvider).filesDao.watchCategoryStats(id.uuid);
});

final deviceInfoProvider = StreamProvider<DeviceInfoEntity?>((ref) async* {
  final id = await ref.watch(deviceIdentityProvider.future);
  yield* ref.watch(databaseProvider).stateDao.watchDeviceInfo(id.uuid);
});

final scanStateProvider = StreamProvider<ScanStateEntity?>(
  (ref) => ref.watch(databaseProvider).stateDao.watchScanState(),
);

final pendingCountProvider = StreamProvider<int>((ref) async* {
  final id = await ref.watch(deviceIdentityProvider.future);
  yield* ref.watch(databaseProvider).pendingDao.watchPendingCount(id.uuid);
});

final latestSyncProvider = StreamProvider<SyncHistoryEntity?>(
  (ref) => ref.watch(databaseProvider).stateDao.watchLatestSync(),
);

final scanHistoryProvider = StreamProvider<List<ScanHistoryEntity>>(
  (ref) => ref.watch(databaseProvider).stateDao.watchScanHistory(),
);

final storageStatsProvider = FutureProvider.autoDispose<StorageStats?>(
  (ref) => ref.watch(storageBridgeProvider).storageStats(),
);

/// (category or null, minSize or null, limit)
final filesProvider = StreamProvider.autoDispose
    .family<List<FileEntity>, (String?, int?, int)>((ref, q) async* {
  final id = await ref.watch(deviceIdentityProvider.future);
  yield* ref.watch(databaseProvider).filesDao.watchFiles(
        deviceUuid: id.uuid,
        category: q.$1,
        minSize: q.$2,
        limit: q.$3,
      );
});
