
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/authentication/biometric/biometric_helper.dart';
import 'package:bahamas_connect/modules/splash/provider/splash_provider.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashState();
}
final bioMetric = BiometricHelper();
class _SplashState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<SplashProvider>().navigateToMainScreen(context);
bioMetric.canAuthenticate();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Container(
          height: 180.h,
          width: 180.w,
          padding: EdgeInsets.symmetric(horizontal: 45.w),
          decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
          child: SizedBox(
            height: 117.h,
            child: Image.asset(
              AppAssets.logoWhite,
              height: 117.h,
            ),
          ),
        ),
      ),
    );
  }
}
