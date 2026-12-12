import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/providers.dart';
import 'device_identity.dart';
import 'device_identity_service.dart';

final deviceIdentityServiceProvider = Provider<DeviceIdentityService>(
  (ref) => DeviceIdentityService(ref.watch(sharedPrefsProvider)),
);

final deviceIdentityProvider = FutureProvider<DeviceIdentity>(
  (ref) => ref.watch(deviceIdentityServiceProvider).getOrCreate(),
);
