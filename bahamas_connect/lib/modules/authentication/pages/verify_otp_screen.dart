import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/core/utils/utils.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_colors.dart';
import '../../../main.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

final FocusNode focusNode = FocusNode();

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider =
          Provider.of<AuthenticationProvider>(context, listen: false);
      authProvider.otpController.clear();
     final imageurl=  sp?.getString(LocalConfig.uploadGovernmentID);

      log("this is uploaded image in verify otp screen $imageurl");
      Provider.of<AuthenticationProvider>(context, listen: false).initTimer();
    });
    super.initState();
  }

  @override
  void dispose() {
    Provider.of<AuthenticationProvider>(context, listen: false).stopTimer();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final defaultPinTheme = PinTheme(
      width: 80,
      height: 60,
      textStyle: TextStyle(fontSize: 20, color: Colors.black87),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [],
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColors.primary, width: 1.5),
        boxShadow: [],
      ),
    );
    return Scaffold(
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
        return Form(
          key: _formKey,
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
                      text: "Verify Account",
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox2,
                    BahamasTextWidget(
                      text: "A 4 digit code has been sent to ",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    BahamasTextWidget(
                      text: authProvider
                          .hideEmail(authProvider.emailController.text),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                    hSizedBox2,
                    Pinput(
                      length: 4,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      autofillHints: null,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      submittedPinTheme: submittedPinTheme,
                      showCursor: true,
                      cursor: Text("|"),
                      mouseCursor: WidgetStateMouseCursor.textable,
                      autofocus: true,
                      onTap: () {
                        // authProvider.otpController.selection = TextSelection.collapsed(offset: index);
                      },
                      validator: (val) {
                        if (val!.isEmpty) {
                          return "Please enter pin";
                        }
                        if (val.length < 4) {
                          return "Pin must be of 4 digits";
                        }
                        return null;
                      },
                      preFilledWidget: Text("-"),
                      keyboardType: TextInputType.number,
                      controller: authProvider.otpController,
                    ),
                    hSizedBox3,
                    BahamasTextWidget(
                      text: "Didn’t receive OTP?",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BahamasButton(
                          buttonColor: AppColors.transparent,
                          onTap: () async {
                            await authProvider.resendOTP();
                          },
                          buttonText: "Resend OTP",
                          textColor: AppColors.black,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        BahamasTextWidget(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondary,
                            text: authProvider.isTimerVisible
                                ? authProvider.getSendOTPCount()
                                : '')
                      ],
                    ),
                    hSizedBox2,
                    authProvider.isButtonLoading
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : BahamasButton(
                            height: 60.h,
                            radius: BorderRadius.circular(98),
                            width: MediaQuery.of(context).size.width,
                            onTap: () {
                              if (authProvider.otpController.text.isEmpty) {
                                Utils.toastMessage("Please enter pin");
                              }
                              if (authProvider.otpController.text.length < 4) {
                                Utils.toastMessage("Pin must be of 4 digits");
                              } else {
                                authProvider.verifyOtp();
                              }
                            },
                            buttonText: "Verify",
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
