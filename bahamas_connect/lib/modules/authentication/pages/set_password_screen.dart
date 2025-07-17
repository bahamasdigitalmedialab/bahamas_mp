import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../components/customSnackBar.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/utils.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        final provider =
            Provider.of<AuthenticationProvider>(context, listen: false);
        provider.passwordController = TextEditingController();
        provider.confirmPasswordController = TextEditingController();
      },
    );
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    final provider =
        Provider.of<AuthenticationProvider>(context, listen: false);
    provider.clearController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final setPasswordFormKey = GlobalKey<FormState>();
    return PopScope(
canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        Navigator.pushNamed(context, AppRoutes.signin,);
      },
      child: Scaffold(
        body: Consumer<AuthenticationProvider>(
            builder: (context, authProvider, child) {
          return Form(
            autovalidateMode: AutovalidateMode.disabled,

            key: setPasswordFormKey,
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
                      hSizedBox2,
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
                        text: authProvider.isRegister
                            ? "Set Password"
                            : "Reset Password",
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,
                      ),
                      hSizedBox2,
                      BahamasTextWidget(
                        text:
                            "Your password must be unique and a combination of at least 1 upper case, 1 lower case, 1 special character, 1 number and of minimum 8 length.",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                      hSizedBox2,

                      // Password
                      BahamasTextFormField(
                        autoValidateMode: AutovalidateMode.disabled,
                        label: "Enter Password",
                        hintText: "Enter your password",
                        inputFormatters: [LengthLimitingTextInputFormatter(15)],
                        isPassword: true,
                        obscureText: authProvider.isPasswordObscured,
                        validator: (value) {
                          RegExp regex = RegExp(
                              r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*[\W_]).{8,}$');
                          if (value == null) {
                            return null;
                          } else if (value.isEmpty) {
                            return 'Please enter password';
                          } else {
                            if (!regex.hasMatch(value)) {
                              return 'Password must contain at least 1 upper case, 1 lower case, 1 special character, 1 number and of minimum 8 Character';
                            } else {
                              return null;
                            }
                          }
                        },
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
                      // Re-Password
                      BahamasTextFormField(
                        label: "Re-enter Password",
                        hintText: "Re-enter your password",
                        inputFormatters: [LengthLimitingTextInputFormatter(15)],
                        autoValidateMode: AutovalidateMode.disabled,
                        isPassword: true,
                        // validator: (value) {
                        //   RegExp regex = RegExp(
                        //       r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*[\W_]).{8,}$');
                        //   if (value == null) {
                        //     return null;
                        //   } else if (value.isEmpty) {
                        //     return 'Please enter password';
                        //   } else {
                        //     if (!regex.hasMatch(value)) {
                        //       return 'Password must contain at least 1 upper case, 1 lower case, 1 special character, 1 number and of minimum 8 Character';
                        //     } else {
                        //       return null;
                        //     }
                        //   }
                        // },
                        obscureText: authProvider.isConfirmPasswordObscured,
                        onVisibilityIconTap: () {
                          authProvider.toggleConfirmPasswordVisibility();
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
                        controller: authProvider.confirmPasswordController,
                      ),
                      hSizedBox2,
                      authProvider.isLoading
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : BahamasButton(
                              height: 60,
                              radius: BorderRadius.circular(98),
                              width: MediaQuery.of(context).size.width,
                              onTap: () async {
                                log(authProvider.passwordController.text);
                                log(authProvider.confirmPasswordController.text);
                                if (setPasswordFormKey.currentState?.validate() ??
                                    false) {
                                  log("use for ${authProvider.userForValue}");
                                  if (authProvider.passwordController.text
                                          .trim() ==
                                      authProvider.confirmPasswordController.text
                                          .trim()) {
                                    if (authProvider.userForValue == "SignUp") {
                                      log("use for ${authProvider.userForValue} and classed signUp Api");

                                      await authProvider.signUp();
                                    } else if (authProvider.userForValue ==
                                        "ForgetPassword") {
                                      log("use for ${authProvider.userForValue} and classed set password");
                                      await authProvider.setPassword();
                                    }
                                    // else {
                                    //   authProvider.signUp();
                                    //   CustomSnackbar.redShowSnackBar("Error", "Use For Value not Defined");
                                    // }
                                  } else {
                                    Utils.toastMessage("Password and Re-Enter Password Don't Match");
                                    // CustomSnackbar.redShowSnackBar(
                                    //     "Error", "Password Does Not Match");
                                  }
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
      ),
    );
  }
}
