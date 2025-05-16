import 'package:bahamas_connect/core/routes/route_manager.dart';
import 'package:bahamas_connect/core/services/local/local_service.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:bahamas_connect/modules/onBoarding/provider/on_boarding_provider.dart';
import 'package:bahamas_connect/modules/splash/provider/splash_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'core/routes/routes.dart';
import 'core/services/navigator_service.dart';
import 'modules/access_forums/provider/access_forums_provider.dart';
import 'modules/change_password/provider/change_password_provider.dart';
import 'modules/manage_policy/provider/policy_provider.dart';
import 'modules/massage/provider/massage_provider.dart';
import 'modules/my_profile/provider/my_profile_provider.dart';
import 'modules/polls_and_surveys/provider/polls_provider.dart';

void lockOrientation() {
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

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
      providers: [
        ChangeNotifierProvider(create: (context) => SplashProvider()),
        ChangeNotifierProvider(create: (context) => OnBoardingProvider()),
        ChangeNotifierProvider(create: (context) => AuthenticationProvider()),
        ChangeNotifierProvider(create: (context) => DashboardProvider()),
        ChangeNotifierProvider(create: (context) => MpTeamProvider()),
        ChangeNotifierProvider(create: (context) => GroupListProvider()),
        ChangeNotifierProvider(create: (context) => ChangePasswordProvider()),
        ChangeNotifierProvider(create: (context) => MyProfileProvider()),
        ChangeNotifierProvider(create: (context) => PolicyProvider()),
        ChangeNotifierProvider(create: (context) => PollsProvider()),
        ChangeNotifierProvider(create: (context) => AccessForumsProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 846),
        minTextAdapt: true,
        splitScreenMode: true,
        useInheritedMediaQuery: true,
        child: MaterialApp(
          title: 'Bahamas Connect',
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigatorService.navigatorKey,
          initialRoute: AppRoutes.splash,
          routes: RouteManager.routes,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.white,
            useMaterial3: true,
          ),
        ),
      ),
    );
  }
}
