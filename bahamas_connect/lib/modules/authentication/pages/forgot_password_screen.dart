import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_colors.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
        return Form(
          // key: signinFormKey,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    hSizedBox3,
                    Container(
                      height: 100,
                      width: 100,
                      padding: EdgeInsets.symmetric(horizontal: 25),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: AppColors.primary),
                      child: Image.asset(
                        AppAssets.logoWhite,
                        height: 70,
                      ),
                    ),
                    hSizedBox1,
                    BahamasTextWidget(
                      text: "Forgot Password",
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox2,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 18),
                      child: BahamasTextWidget(
                        text:
                            "Please Enter your email address to receive a verification code",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                    ),
                    hSizedBox3,
                    // Email
                    BahamasTextFormField(
                      label: "Email Address",
                      hintText: "Enter Email address",
                      inputFormatters: [LengthLimitingTextInputFormatter(35)],
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.mailIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                      controller: authProvider.emailController,
                    ),

                    hSizedBox3,
                    BahamasButton(
                      height: 60,
                      radius: BorderRadius.circular(98),
                      width: MediaQuery.of(context).size.width,
                      onTap: () async {
                        authProvider.updateIsRegister(false);
                        authProvider.setUseForValue('ForgetPassword');
                        await authProvider.sendOtp();

                      },
                      buttonText: "Continue",
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
