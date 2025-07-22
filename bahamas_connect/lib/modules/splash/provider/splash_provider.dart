import 'dart:developer';

import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../main.dart';

class SplashProvider extends ChangeNotifier {
  Future<void> navigateToMainScreen(BuildContext context) async {
    // Navigator.pushReplacementNamed(context, RoutesList.onboadingScreen);
         final isRemember =  sp?.getBool(LocalConfig.isRememberMeChecked);
    final profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    Future.delayed(const Duration(seconds: 1), () async {
      String? token = sp?.getString(LocalConfig.token);
      // await profileProvider.validateJWT();
      if (token != null) {
        if (token == "SignIn") {
          Navigator.pushNamedAndRemoveUntil(
            navKey.currentContext!,
            // navKey.currentContext!,
            AppRoutes.signin,
            (route) => false,
          );
        } else {
          if(isRemember ?? false){
          profileProvider.validateJWT();}
          else {
            sp?.putString(LocalConfig.token , "SignIn");
            Navigator.pushNamedAndRemoveUntil(
              navKey.currentContext!,
              // navKey.currentContext!,
              AppRoutes.signin,
                  (route) => false,
            );
          }
          //   Navigator.pushNamedAndRemoveUntil(
          //   navKey.currentContext!,
          //   // navKey.currentContext!,
          //   AppRoutes.dashboard,
          //       (route) => false,
          // );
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
      } else {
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
