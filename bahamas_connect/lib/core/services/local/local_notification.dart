//
//
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
//
// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
// FlutterLocalNotificationsPlugin();
//
// void showNotification(RemoteNotification notification) {
//   const AndroidNotificationDetails androidDetails =
//   AndroidNotificationDetails(
//     'channel_id',
//     'channel_name',
//     channelDescription: 'channel_description',
//     importance: Importance.high,
//     priority: Priority.high,
//   );
//
//   const DarwinNotificationDetails darwinDetails = DarwinNotificationDetails();
//
//   const NotificationDetails platformDetails =
//   NotificationDetails(android: androidDetails, iOS: darwinDetails);
//
//   flutterLocalNotificationsPlugin.show(
//     0, // Notification ID
//     notification.title,
//     notification.body,
//     platformDetails,
//   );
// }
//
//
