import 'dart:async';

import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(seconds: 3),
      () {
        Navigator.pushNamed(context, AppRoutes.onBoarding);
      },
    );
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
