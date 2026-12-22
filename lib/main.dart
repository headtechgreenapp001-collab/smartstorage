import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/services/providers.dart';
import 'platform/android/background_runner.dart';
import 'platform/ios/ios_folder_access.dart';
import 'push_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await PushService.setup();
  runApp(
    ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: const SmartStorageApp(),
    ),
  );

  // iOS only: right after the app opens ask for Photos, Music and the
  // folder (one after another). Android is not touched.
  if (Platform.isIOS) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 800));
      await IosStartupPermissions.run(prefs);
    });
  }
}

/// Entry point used by the Kotlin WorkManager worker (headless engine).
@pragma('vm:entry-point')
Future<void> backgroundMain() => BackgroundRunner.run();
