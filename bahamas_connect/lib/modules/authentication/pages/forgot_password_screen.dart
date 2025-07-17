import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:bahamas_connect/modules/event_calender/pages/create_new_event_screen.dart';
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
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final authProvider =
          Provider.of<AuthenticationProvider>(context, listen: false);
      authProvider
        ..clearController()
        ..stopTimer();
      //
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
        return Form(
          autovalidateMode: AutovalidateMode.disabled,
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
                      text: "Forgot Password",
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox2,
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 18),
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

                      autoValidateMode: AutovalidateMode.disabled,
                      label: "Email Address",
                      hintText: "Enter Email address",
                      inputFormatters: [LengthLimitingTextInputFormatter(35)],
                      validator: (val) {
                        if ((val ?? "").isEmpty) {
                          return "Please enter your email";
                        }
                        if (!RegExp(
                                r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                            .hasMatch(val!)) {
                          return "Please enter a valid email";
                        }
                        return null;
                      },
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
                    authProvider.isLoading
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : BahamasButton(
                            height: 60,
                            radius: BorderRadius.circular(98),
                            width: MediaQuery.of(context).size.width,
                            onTap: () async {
                              authProvider.updateIsRegister(false);
                              authProvider.setUseForValue('ForgetPassword');
                              if (_formKey.currentState!.validate()) {
                                await authProvider.sendOtp();
                              }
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
