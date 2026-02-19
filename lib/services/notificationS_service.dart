import 'package:flutter_local_notifications/flutter_local_notifications.dart';
 class NotificationsService {
  static final _notifications = FlutterLocalNotificationsPlugin();
  static Future init() async {
    const AndroidInitializationSettings androidSettings=AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings=InitializationSettings(android: androidSettings);
    await _notifications.initialize(settings);
  }
  static Future showNotification({
    int id=0,
    String? title,
    String? body,
    String? payload,
  }) async =>
      _notifications.show(id, title, body, const NotificationDetails(
        android: AndroidNotificationDetails(
          'channel id',
          'channel name',
          channelDescription: 'channel description',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ), payload: payload);
      
 }
