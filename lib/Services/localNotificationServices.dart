import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();
  static void initialize() {
    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: AndroidInitializationSettings('logod'),
    );
    _notificationsPlugin.initialize(initializationSettings);
  }
  static void showNotification(RemoteMessage message) {
    const NotificationDetails notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        "fcm_channel", // unique channel id
        "FCM Notifications", // channel name
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
    _notificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      message.notification?.title,
      message.notification?.body,
      notificationDetails,
    );
  }
}
// class LocalNotificationService {
//   static final FlutterLocalNotificationsPlugin _notificationsPlugin =
//       FlutterLocalNotificationsPlugin();
//
//   static void initialize() {
//     const InitializationSettings initializationSettings =
//         InitializationSettings(
//           android: AndroidInitializationSettings('logod'),
//         );
//     _notificationsPlugin.initialize(initializationSettings);
//   }
//
//   static void showNotification(RemoteMessage message) {
//     const NotificationDetails notificationDetails = NotificationDetails(
//       android: AndroidNotificationDetails(
//         "fcm_channel",
//         "FCM Notification",
//         importance: Importance.max,
//         priority: Priority.high,
//       ),
//     );
//     _notificationsPlugin.show(
//         DateTime.now().millisecondsSinceEpoch,   // 1000
//         message.notification?.title,
//         message.notification?.body,
//         notificationDetails
//     );
//   }
//
// }
