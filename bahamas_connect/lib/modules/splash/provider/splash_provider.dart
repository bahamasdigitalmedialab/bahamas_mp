import 'dart:developer';

import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../main.dart';
import '../../authentication/biometric/biometric_config.dart';

class SplashProvider extends ChangeNotifier {
  Future<void> navigateToMainScreen(BuildContext context) async {
    // Navigator.pushReplacementNamed(context, RoutesList.onboadingScreen);
    final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);

    Future.delayed(const Duration(seconds: 3), () async {
      String? token = sp?.getString(LocalConfig.token);
      // await profileProvider.validateJWT();
      log("this is token $token");

      if (token != null ) {
        if(token == "SignIn"){
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          // navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );}else {
          Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          // navKey.currentContext!,
          AppRoutes.dashboard,
              (route) => false,
        );
        }
//         final bool isValidated =  await profileProvider.validateJWT();
//         log("splash provider token avaiable ==> $token");
// isValidated ?
//         Navigator.pushNamedAndRemoveUntil(
//           navKey.currentContext!,
//           // navKey.currentContext!,
//           AppRoutes.dashboard,
//               (route) => false,
//         ) :   Navigator.pushNamedAndRemoveUntil(
//     navKey.currentContext!,
//   // navKey.currentContext!,
//   AppRoutes.signin,
//       (route) => false,
// );
      } else
      {
        log("splash provider token not available ==> $token");
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          // navKey.currentContext!,
          AppRoutes.onBoarding,
              (route) => false,
        );

      }
    });
  }
}
