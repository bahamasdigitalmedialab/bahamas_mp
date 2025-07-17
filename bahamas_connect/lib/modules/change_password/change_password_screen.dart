import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/utils.dart';
import 'provider/change_password_Provider.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: CommonAppbar(title: "Change Password"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Consumer<ChangePasswordProvider>(
            builder: (BuildContext context, controller, Widget? child) {
              return Form(
                autovalidateMode: AutovalidateMode.disabled,

                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextFormField(
                      autoValidateMode: AutovalidateMode.disabled,
                      label: "Current Password",
                      hintText: "Current Password",
                      //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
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
                      obscureText: controller.isCurrentPassStatus,
                      onVisibilityIconTap: () {
                        controller.changeCurrentPassStatus();
                      },
                      controller: controller.oldPasswordController,
                    ),
                    BahamasTextFormField(
                      label: "New Password",
                      hintText: "New Password",
                      //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                      isPassword: true,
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
                      // isValidator: false,
                      obscureText: controller.isNewPassStatus,
                      onVisibilityIconTap: () {
                        controller.changeNewPassStatus();
                      },
                      controller: controller.newPasswordContoller,
                    ),
                    BahamasTextFormField(
                      label: "Re-Enter New Password",
                      hintText: "Re-Enter Password",
                      //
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
                      //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                      isPassword: true,
                      // isValidator: false,
                      obscureText: controller.isReEnterNewPassStatus,
                      onVisibilityIconTap: () {
                        controller.changeReEnterNewPassStatus();
                      },
                      controller: controller.reEnterNewPassController,
                    ),
                    SizedBox(height: 30.h),
                    controller.isLoading
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : BahamasButton(
                            textStyle: GoogleFonts.montserrat(
                              color: AppColors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16.sp,
                            ),
                            radius: BorderRadius.circular(100.r),
                            onTap: () {
                              log("change Password clicked");

                              // if(controller.oldPasswordController.text.trim().isEmpty) {
                              //   Utils.toastMessage("Enter Your Current Password");
                              // }

                              if (_formKey.currentState!.validate()) {
                                if (controller.newPasswordContoller.text
                                        .trim() !=
                                    controller.reEnterNewPassController.text
                                        .trim()) {
                                  Utils.toastMessage(
                                      "Re-enter password not match new password");
                                } else {
                                  controller.changePassword();
                                }
                              }
                            },
                            buttonText: 'Update Password')
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
