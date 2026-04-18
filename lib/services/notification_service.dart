import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:vibration/vibration.dart';

class NotificationService {
  NotificationService._internal();

  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    const android = AndroidInitializationSettings('ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(const InitializationSettings(android: android, iOS: ios));
    _initialized = true;
  }

  Future<void> notifySessionEnded({required bool breakTime}) async {
    await _plugin.show(
      breakTime ? 2 : 1,
      breakTime ? 'Break finished' : 'Focus session complete',
      breakTime
          ? 'Ready to start the next study session?'
          : 'Take a short break and reset your mind.',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'focusbuddy_timer',
          'FocusBuddy Timer',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
    if (await Vibration.hasVibrator() ?? false) {
      await Vibration.vibrate(duration: 400);
    }
  }

  Future<void> notifyGoalReminder(String title) async {
    await _plugin.show(
      title.hashCode,
      'Goal deadline approaching',
      title,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'focusbuddy_goals',
          'FocusBuddy Goals',
          importance: Importance.defaultImportance,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  Future<void> dispose() async {
    await _plugin.cancelAll();
    _initialized = false;
  }
}
