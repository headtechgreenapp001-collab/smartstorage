import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/services/providers.dart';
import 'platform/android/background_runner.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: const SmartStorageApp(),
    ),
  );
}

/// Entry point used by the Kotlin WorkManager worker (headless engine).
@pragma('vm:entry-point')
Future<void> backgroundMain() => BackgroundRunner.run();
