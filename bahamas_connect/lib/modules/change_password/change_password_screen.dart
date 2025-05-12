import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/change_password/provider/change_password_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Change Password"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Consumer<ChangePasswordProvider>(
            builder: (BuildContext context, controller, Widget? child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BahamasTextFormField(
                    label: "Current Password",
                    hintText: "Current Password",
                    //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                    isPassword: true,
                    obscureText: controller.isCurrentPassStatus,
                    onVisibilityIconTap: () {
                      controller.changeCurrentPassStatus();
                    },
                    controller: controller.currentPassController,
                  ),
                  BahamasTextFormField(
                    label: "New Password",
                    hintText: "New Password",
                    //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                    isPassword: true,
                    obscureText: controller.isNewPassStatus,
                    onVisibilityIconTap: () {
                      controller.changeNewPassStatus();
                    },
                    controller: controller.newPassController,
                  ),
                  BahamasTextFormField(
                    label: "Re-Enter New Password",
                    hintText: "Re-Enter Password",
                    //  inputFormatters: [LengthLimitingTextInputFormatter(15)],
                    isPassword: true,
                    obscureText: controller.isReEnterNewPassStatus,
                    onVisibilityIconTap: () {
                      controller.changeReEnterNewPassStatus();
                    },
                    controller: controller.reEnterNewPassController,
                  ),
                  SizedBox(height: 30.h),
                  BahamasButton(
                      textStyle: GoogleFonts.montserrat(
                        color: AppColors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                      ),
                      radius: BorderRadius.circular(100.r),
                      onTap: () {},
                      buttonText: 'Update Password')
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
