import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/notification_service.dart';
import '../../core/services/providers.dart';
import '../../features/sync/sync_providers.dart';

/// Runs inside the headless Flutter engine started by the Kotlin
/// ReconcileWorker (androidx WorkManager, every ~6h, battery-not-low).
/// Does one lightweight reconciliation + sync cycle, then reports back.
class BackgroundRunner {
  static const _channel = MethodChannel('ssa/background');

  static Future<void> run() async {
    DartPluginRegistrant.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    var ok = false;
    ProviderContainer? container;
    try {
      final prefs = await SharedPreferences.getInstance();
      container = ProviderContainer(
        overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      );
      await NotificationService.init();
      await container.read(orchestratorProvider).runBackgroundCycle();
      ok = true;
    } catch (_) {
      ok = false;
    } finally {
      container?.dispose();
    }
    await _channel.invokeMethod('finished', {'success': ok});
  }
}
