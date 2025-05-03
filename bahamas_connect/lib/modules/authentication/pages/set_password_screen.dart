import 'package:bahamas_connect/components/Bahamas_modal.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final setPasswordFormKey = GlobalKey<FormState>();
    return Scaffold(
      body: Consumer<AuthenticationProvider>(
          builder: (context, authProvider, child) {
        return Form(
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
                          "Your password must be unique and include at least 3 special characters",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    hSizedBox2,

                    // Password
                    BahamasTextFormField(
                      label: "Enter Password",
                      hintText: "Enter your password",
                      inputFormatters: [LengthLimitingTextInputFormatter(15)],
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
                    // Re-Password
                    BahamasTextFormField(
                      label: "Re-enter Password",
                      hintText: "Re-enter your password",
                      inputFormatters: [LengthLimitingTextInputFormatter(15)],
                      isPassword: true,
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
                    BahamasButton(
                      height: 60,
                      radius: BorderRadius.circular(98),
                      width: MediaQuery.of(context).size.width,
                      onTap: () {
                        if (authProvider.isRegister) {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.accountSuccessfully,
                          );
                        } else {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => BahamasModal(
                              title: 'Successfully Changed',
                              message:
                                  'Your password has been successfully changed!',
                              buttonText: 'Back to Login',
                              onButtonPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          );
                        }
                      },
                      buttonText: "Set Password",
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
