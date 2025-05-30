//
// import 'dart:developer';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// import '../../../main.dart';
// import '../local/local_config.dart';
//
//
// // Background message handler (must be a top-level function)
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   log("Handling a background message: ${message.notification?.body ?? ""}");
//
//   PushNotification notification = PushNotification(
//     title: message.notification?.title,
//     body: message.notification?.body,
//   );
//
//   NotificationService.instance.notificationRoute(notification);
// }
//
// // Singleton NotificationService
// class NotificationService {
//   NotificationService._();
//
//   static final instance = NotificationService._();
//   final FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
//
//   Future<void> registerNotification() async {
//     await Firebase.initializeApp();
//     FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
//
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//       provisional: false,
//     );
//
//     try {
//       String? token = await messaging.getToken();
//       print("FCM Token => $token");
//       await sp?.putString(LocalConfig.fcmToken, token ?? "");
//     } catch (e) {
//       print("Error getting FCM token => $e");
//     }
//
//     Future.delayed(const Duration(seconds: 1), () {
//       log("Stored FCM Token: ${sp?.getString(LocalConfig.fcmToken)}");
//     });
//
//     await _setupLocalNotifications();
//     _listenToMessages();
//     await _checkForInitialMessage();
//   }
//
//   void _listenToMessages() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       PushNotification notification = PushNotification(
//         title: message.notification?.title,
//         body: message.notification?.body,
//       );
//       showLocalNotification(notification.title ?? "", notification.body ?? "");
//       log("Foreground message: ${notification.body ?? ""}");
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       PushNotification notification = PushNotification(
//         title: message.notification?.title,
//         body: message.notification?.body,
//       );
//       notificationRoute(notification);
//       showLocalNotification(notification.title ?? "", notification.body ?? "");
//       log("Message opened from background: ${message.notification?.body ?? ""}");
//     });
//   }
//
//   Future<void> _checkForInitialMessage() async {
//     RemoteMessage? initialMessage = await messaging.getInitialMessage();
//     if (initialMessage != null) {
//       PushNotification notification = PushNotification(
//         title: initialMessage.notification?.title,
//         body: initialMessage.notification?.body,
//       );
//       showLocalNotification(notification.title ?? "", notification.body ?? "");
//     }
//   }
//
//   Future<void> _setupLocalNotifications() async {
//     const AndroidInitializationSettings androidInitSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const DarwinInitializationSettings iosInitSettings = DarwinInitializationSettings(requestProvisionalPermission: true);
//     const InitializationSettings initSettings = InitializationSettings(
//       android: androidInitSettings,
//       iOS: iosInitSettings,
//     );
//
//     await _localNotifications.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: _onLocalNotificationTap,
//     );
//   }
//
//   void _onLocalNotificationTap(NotificationResponse response) {
//     log("Tapped on local notification with payload: ${response.payload}");
//     // You can handle navigation here if needed
//   }
//
//   void showLocalNotification(String title, String body) {
//     const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
//       '0',
//       'general',
//       playSound: true,
//       importance: Importance.high,
//     );
//     const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBanner: true,
//       presentSound: true,
//       presentBadge: true,
//       interruptionLevel: InterruptionLevel.active,
//     );
//     const NotificationDetails platformDetails = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );
//
//     _localNotifications.show(0, title, body, platformDetails, payload: "payload_data");
//   }
//
//   void notificationRoute(PushNotification notification) {
//     // TODO: Implement your navigation logic here
//     log("Routing notification: ${notification.title} - ${notification.body}");
//   }
// }
//
// class PushNotification {
//   PushNotification({
//     this.title,
//     this.body,
//     this.type,
//   });
//
//   final String? title;
//   final String? body;
//   final String? type;
// }
//
