import 'dart:developer';

import 'package:bahamas_connect/core/routes/route_manager.dart';
import 'package:bahamas_connect/core/services/local/local_service.dart';
import 'package:bahamas_connect/core/utils/app_provider.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit/media_kit.dart';
import 'package:provider/provider.dart';
import 'core/routes/routes.dart';
import 'core/services/local/local_config.dart';
import 'core/services/local/shared_prefrences.dart';
import 'core/services/network/notification_services.dart';
import 'core/utils/app_colors.dart';
import 'firebase_options11.dart';

GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();
SpUtil? sp;
void lockOrientation() {
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    // DeviceOrientation.portraitDown,
  ]);
}

void systemUI() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.dark,
      statusBarColor: AppColors.white,
      systemNavigationBarColor: AppColors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
}

// Future<void> dotENV() async {
//   await dotenv.load(fileName: ".env");
// }

// Future<void> getFCMToken() async {
//   String? token = "";
//   try {
//     token = await FirebaseMessaging.instance.getToken();
//   } catch (e) {
//     print("error in fcmToken $e");
//     token = "abcd";
//   }
//   print("fcmToken $token");
//   LocalService.instance.setData(LocalKeys.instance.fcmToken, token);
// }

Future<void> initSharedPrefsService() async {
  await LocalService.instance.init();
}

Future<void> initStartUpServices() async {
  lockOrientation();
}

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print('Handling a background message: ${message.messageId}');
// }
// @pragma('vm:entry-point')
// Future<void> backgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
// }
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initStartUpServices();
  // ✅ Initialize media_kit before running the app
  MediaKit.ensureInitialized();
  // try {
  //
  // } catch (e) {
  //   print("error=>$e");
  // }

  // FirebaseMessaging messaging = FirebaseMessaging.instance;

  // await messaging.requestPermission(
  //   alert: true,
  //   badge: true,
  //   sound: true,
  // );

  // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //   print('📥 Foreground message received: ${message.notification?.title}');
  // });
  //
  // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
  //   print('🔗 User tapped on notification');
  // });
  //
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // await FlutterDownloader.initialize(
  //       debug: true // optional: show logs in console
  //   );
  sp = await SpUtil.getInstance();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  await messaging.requestPermission(alert: true, badge: true, sound: true);
  await NotificationService.instance.registerNotification();
  String? token = await messaging.getToken();
  // log("fcmToken ==> $token");
  sp?.putString(LocalConfig.fcmToken, token ?? '');
  // String? token = await messaging.getToken();
  // print("fcmToken ==> $token");
  //
  // sp?.putString(LocalConfig.fcmToken, token ?? "");
  // final token1 = sp?.getString(LocalConfig.fcmToken);
  // print("fcmToken ==> $token1");
  runApp(BahamasConnect());
}

class BahamasConnect extends StatefulWidget {
  const BahamasConnect({super.key});

  @override
  State<BahamasConnect> createState() => _BahamasConnectState();
}

class _BahamasConnectState extends State<BahamasConnect> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProvider.appProviders,
      child: ScreenUtilInit(
        designSize: const Size(390, 846),
        minTextAdapt: true,
        splitScreenMode: true,
        useInheritedMediaQuery: true,
        child: MaterialApp(
          localizationsDelegates: [
            CountryLocalizations.delegate,
          ],
          title: 'Bahamas Connect',
          debugShowCheckedModeBanner: false,
          navigatorKey: navKey,
          initialRoute: AppRoutes.splash,
          // routes: RouteManager.getroutes(RouteSettings("/")),
          onGenerateRoute: (settings) {
            final routes = RouteManager.getRoutes(settings);
            final WidgetBuilder? builder = routes[settings.name];
            return MaterialPageRoute(builder: builder!, settings: settings);
          },
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.white,
            useMaterial3: true,
          ),
        ),
      ),
    );
  }
}
