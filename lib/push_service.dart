// lib/push_service.dart     (OPTIONAL - only needed for "works when the app is closed")
// pubspec.yaml needs:  firebase_core: ^3.13.0   firebase_messaging: ^15.2.5
// firebase_options.dart: lib/firebase_options.dart (made by hand from google-services.json)
//
// Never crashes the app: if Firebase / push is not available (for example a free-Apple-ID
// iPhone build), everything here fails silently and the normal in-app polling still works.
import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'firebase_options.dart';
import 'transfer_service.dart';

// The Android google-services plugin may already have started Firebase, so only start it if needed.
Future<void> _initFirebase() async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    }
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') rethrow;   // already started: fine
  }
}

@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  // The system tray already shows the notification when the app is closed.
  // Nothing else is needed: when the user taps it, the app opens and shows the Approve dialog.
  await _initFirebase();
}

class PushService {
  PushService._();

  static final StreamController<void> _triggers = StreamController<void>.broadcast();
  static bool _ready = false;

  /// Give this to TransferRequestListener(triggers: PushService.triggers)
  static Stream<void> get triggers => _triggers.stream;

  /// Call once in main(), before runApp().
  static Future<void> setup() async {
    try {
      await _initFirebase();
      FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
      _ready = true;
    } catch (e) {
      debugPrint('PUSH setup skipped: $e');
    }
  }

  /// Call after the user is logged in (the server needs your device token to save the push token).
  static Future<void> start(TransferService service) async {
    if (!_ready) return;
    try {
      final fm = FirebaseMessaging.instance;

      // Android 13+ and iOS show the "Allow notifications" prompt here.
      await fm.requestPermission(alert: true, badge: true, sound: true);
      await fm.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);

      final token = await fm.getToken();
      if (token != null) await service.registerPushToken(token);
      fm.onTokenRefresh.listen((t) => service.registerPushToken(t));

      // App open: push arrives -> check for requests right away.
      FirebaseMessaging.onMessage.listen((_) => _triggers.add(null));
      // User tapped the notification while the app was in the background.
      FirebaseMessaging.onMessageOpenedApp.listen((_) => _triggers.add(null));
    } catch (e) {
      debugPrint('PUSH start skipped: $e');
    }
  }
}
