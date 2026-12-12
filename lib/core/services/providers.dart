import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../security/secure_store.dart';

/// Overridden in main() with the initialised instance.
final sharedPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPrefsProvider not overridden'),
);

final secureStoreProvider = Provider<SecureStore>((ref) => SecureStore());
