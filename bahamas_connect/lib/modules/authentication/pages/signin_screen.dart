import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/navigator_service.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  @override
  Widget build(BuildContext context) {
    final signinFormKey = GlobalKey<FormState>();
    return Scaffold(
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
        return Form(
          key: signinFormKey,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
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
                      text: "Sign In",
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackBlue,
                    ),
                    hSizedBox2,
                    BahamasTextWidget(
                      text:
                          "Get ready to unlock a world of possibilities, Sign in to your account now",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    hSizedBox2,
                    // Email
                    BahamasTextFormField(
                      label: "Email Address",
                      hintText: "Enter Email address",
                      inputFormatters: [LengthLimitingTextInputFormatter(25)],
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
                    // Password
                    BahamasTextFormField(
                      label: "Enter Password",
                      hintText: "Enter your password",
                      inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      isPassword: true,
                      obscureText: authProvider.isPasswordObscured,
                      onVisibilityIconTap: () {
                        authProvider.togglePasswordVisibility();
                      },
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        height: 40,
                        child: Image.asset(
                          AppAssets.lockIcon,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                      controller: authProvider.passwordController,
                    ),
                    hSizedBox,
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Checkbox(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4.0),
                                ),
                                side: BorderSide(
                                  color: AppColors.black,
                                  width: 1.5,
                                ),
                                activeColor: AppColors.primary,
                                value: authProvider.tcPP,
                                onChanged: (bool? value) {
                                  authProvider.agreeTermsCPP();
                                },
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                              InkWell(
                                  onTap: () {
                                    // Navigator.pushNamed(
                                    //     context, AppRoutes.termcondition);
                                  },
                                  child: BahamasTextWidget(
                                    text: "Remember me",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  )),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.forgotPassword,
                            );
                          },
                          child: BahamasTextWidget(
                            text: "Forgot Password",
                            decoration: TextDecoration.underline,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                    ),
                    hSizedBox2,
                    BahamasButton(
                      height: 60,
                      radius: BorderRadius.circular(98),
                      width: MediaQuery.of(context).size.width,
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.dashboard,
                          (Route<dynamic> route) => false,
                        );
                      },
                      buttonText: "Log In",
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        hSizedBox2,
                        Center(
                          child: InkWell(
                            child: BahamasTextWidget(
                              text: "Continue as Guest",
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                        hSizedBox2,
                        Center(
                          child: RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: "Don’t have an account? ",
                                style: GoogleFonts.montserrat(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.black,
                                    height: 1.5)),
                            TextSpan(
                                text: "Sign Up",
                                style: GoogleFonts.montserrat(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.black,
                                    height: 1.5),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.signup,
                                    );
                                  }),
                          ])),
                        ),
                      ],
                    )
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
