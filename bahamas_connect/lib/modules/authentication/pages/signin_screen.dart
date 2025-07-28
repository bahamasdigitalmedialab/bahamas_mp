import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/authentication/provider/login_provider.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:local_auth/local_auth.dart';
import 'package:provider/provider.dart';

import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_colors.dart';
import '../../../main.dart';
import '../../my_profile/provider/my_profile_provider.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final GlobalKey<FormState> signInKey = GlobalKey<FormState>();
  final LocalAuthentication auth = LocalAuthentication();

  @override
  void initState() {
    // TODO: implement initState

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // signInKey;
      final loginProvider = context.read<LoginProvider>();
      final bool? isremember = sp?.getBool(LocalConfig.isRememberMeChecked);
      log(isremember.toString());
      log("is remember me $isremember");
      // loginProvider.isRememberMeChecked = sp?.getBool(LocalConfig.isRememberMeChecked);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final loginProvider = context.read<LoginProvider>();
        final bool? isremember = sp?.getBool(LocalConfig.isRememberMeChecked);

        // if (isremember ?? false) {
        //   final email = sp?.getString(LocalConfig.rememberEmail);
        //   final password = sp?.getString(LocalConfig.rememberPassword);
        //
        //   if (email != null && email.isNotEmpty) {
        //     WidgetsBinding.instance.addPostFrameCallback((_) {
        //       loginProvider.emailController.text = email;
        //       loginProvider.passwordController.text = password ?? "";
        //     });
        //   }
        // }
      });

      // debugPrint(
      //     "Remember email : ${sp?.getString(LocalConfig.rememberEmail)}");
    });
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    signInKey.currentState?.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRemember = sp?.getBool(LocalConfig.isRememberMeChecked);
    final token = sp?.getString(LocalConfig.token);
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);

    // final signinFormKey = GlobalKey<FormState>();
    return Scaffold(
      body: Consumer<LoginProvider>(builder: (context, loginProvider, child) {
        return Form(
            key: signInKey,
            autovalidateMode: AutovalidateMode.disabled,
            child:
                Consumer<LoginProvider>(builder: (context, loginProvider, _) {
              return ListView(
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
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey,
                        ),
                        hSizedBox2,
                        // Email
                        BahamasTextFormField(

                          autoValidateMode: AutovalidateMode.disabled,

                          label: "Email Address",
                          hintText: "Enter Email address",
                          keyboardType: TextInputType.emailAddress,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(35)
                          ],
                          prefixIcon: Container(
                            padding: EdgeInsets.symmetric(vertical: 14),
                            height: 40,
                            child: Image.asset(
                              AppAssets.mailIcon,
                              height: 20,
                              fit: BoxFit.contain,
                            ),
                          ),
                          controller: loginProvider.emailController,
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
                        ),
                        // Password
                        BahamasTextFormField(
                          autoValidateMode: AutovalidateMode.disabled,

                          label: "Enter Password",
                          hintText: "Enter your password",
                          // inputFormatters: [LengthLimitingTextInputFormatter(25)],
                          // inputFormatters: [
                          //   FilteringTextInputFormatter.allow(
                          //       RegExp(r'[a-zA-Z0-9@._-]')),
                          // ],
                          isPassword: true,
                          obscureText: loginProvider.isPasswordObscured,
                          onVisibilityIconTap: () {
                            loginProvider.togglePasswordVisibility();
                          },
                          validator: (value) {
                            // RegExp regex = RegExp(
                            //     r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*[\W_]).{8,}$');
                            if (value!.isEmpty) {
                              return 'Please enter password';
                            } else {
                              return null;
                            }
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
                          controller: loginProvider.passwordController,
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
                                    value: sp?.getBool(
                                            LocalConfig.isRememberMeChecked) ??
                                        false,
                                    onChanged: (bool? value) {
                                      loginProvider.toggleRememberMe(value!);
                                      log(sp!
                                          .getBool(
                                              LocalConfig.isRememberMeChecked)
                                          .toString());
                                      // authProvider.agreeTermsCPP();
                                    },
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  BahamasTextWidget(
                                    text: "Remember me",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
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
                        Container(
                          child: loginProvider.isLoading
                              ? CircularProgressIndicator()
                              : BahamasButton(
                                  height: 60,
                                  radius: BorderRadius.circular(98),
                                  width: MediaQuery.of(context).size.width,
                                  onTap: () async {
                                    log("log in pressed");
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();

                                    if (signInKey.currentState!.validate()) {
                                      await loginProvider.login(context);
                                    }
                                  },
                                  buttonText: "Log In",
                                ),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
//                         hSizedBox2,
//                         Center(
//                           child: InkWell(
//                             onTap: () async {
// // await sp?.putString(LocalConfig.token, "SignIn");
// //                              await Navigator.pushNamedAndRemoveUntil(
// //                                 navKey.currentContext!,
// //                                 AppRoutes.dashboard,
// //                                     (route) => false,
// //                               );
//                             },
//                             child: BahamasTextWidget(
//                               text: "Continue as Guest",
//                               decoration: TextDecoration.underline,
//                             ),
//                           ),
//                         ),
                            hSizedBox2,
                            if(isRemember != false && token != "SignIn")
                              Center(
                                child: TextButton.icon(
                                  onPressed: () {
                                  final myProviderProvider = Provider.of<ProfileProvider>(context, listen: false);
                                  // final isRemember = sp?.getBool(LocalConfig.isRememberMeChecked);
                                  myProviderProvider.validateJWT();
                                },
                                  icon:Icon(Icons.fingerprint_outlined, size: 30.sp,
                                    color: Colors.lightBlue,
                                  ), label: BahamasTextWidget(text: "Login With Your BioMetric",fontSize: 13.sp,),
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
                                        ).then(
                                          (value) {
                                            signInKey.currentState?.reset();
                                            loginProvider.emailController
                                                .clear();
                                            loginProvider.passwordController
                                                .clear();
                                          },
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
              );
            }));
      }),
    );
  }
}
