import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Container(
          height: 180,
          width: 180,
          padding: EdgeInsets.symmetric(horizontal: 45),
          decoration: const BoxDecoration(
              shape: BoxShape.circle, color: AppColors.primary),
          child: SizedBox(
            height: 117,
            child: Image.asset(
              AppAssets.logoWhite,
              height: 117,
            ),
          ),
        ),
      ),
    );
  }
}
