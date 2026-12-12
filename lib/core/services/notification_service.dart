import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static Future<void> init() async {
    if (_ready) return;
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(const InitializationSettings(android: android));
    _ready = true;
  }

  static Future<void> show(String title, String body) async {
    try {
      await init();
      await _plugin.show(
        1001,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'ssa_sync',
            'Sync status',
            channelDescription: 'Problems while syncing file metadata',
            importance: Importance.low,
          ),
        ),
      );
    } catch (_) {
      // Notifications are best-effort (permission may be denied on Android 13+).
    }
  }
}
