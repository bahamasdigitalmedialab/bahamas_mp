import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../main.dart';
import '../../authentication/biometric/biometric_config.dart';

class SplashProvider extends ChangeNotifier {
  Future<void> navigateToMainScreen(BuildContext context) async {
    // Navigator.pushReplacementNamed(context, RoutesList.onboadingScreen);
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    Future.delayed(const Duration(seconds: 3), () async {
      String? token = sp?.getString(LocalConfig.token);
      log("this is token $token");
      if (token != null) {
        log("splash provider token avaiable ==> $token");
        Navigator.pushNamedAndRemoveUntil(
          context,
          // navKey.currentContext!,
          AppRoutes.dashboard,
              (route) => false,
        );
      } else {
        log("splash provider token not available ==> $token");
        Navigator.pushNamedAndRemoveUntil(
          context,
          // navKey.currentContext!,
          AppRoutes.onBoarding,
              (route) => false,
        );

      }
    });
  }
}
