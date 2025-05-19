import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/app_colors.dart';
import '../provider/mp_team_add_edit_model.dart';

class EditMemberScreen extends StatefulWidget {
// MpTeamAddEditModel model;
  const EditMemberScreen({super.key,});

  @override
  State<EditMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<EditMemberScreen> {
  final _formKey = GlobalKey<FormState>();

  // Future<void> _saveMember(BuildContext context) async {
  //   // final mpTeamProvider = navKey.currentContext!.watch()<MpTeamProvider>();
  //   if (_formKey.currentState?.validate() ?? false) {
  //     final model = MpTeamAddEditModel(
  //       email: mpTeamProvider.emailController.text.trim(),
  //       name: mpTeamProvider.nameController.text.trim(),
  //       role: mpTeamProvider.roleController.text.trim(),
  //     );
  //
  //     final mpTeamProvider = context.read<MpTeamProvider>();
  //     await mpTeamProvider.addOrEditMember(context, widget.memberId, model);
  //
  //     Navigator.pop(context); // Go back after save
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Add New Team Member"),
      body: ListView(
        children: [
          Consumer<MpTeamProvider>(builder: (context, mpTeamProvider, child) {
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Consumer<MpTeamProvider>(builder: (context, mpTeamProvider, child) {
                return Form(
                  key: _formKey,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full name
                      BahamasTextFormField(
                        controller: mpTeamProvider.nameController,
                        label: "Full Name",
                        hintText: "Enter full name",
                        inputFormatters: [LengthLimitingTextInputFormatter(25)],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Name is required";
                          }
                          return null;
                        },
                        prefixIcon: Container(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          height: 40,
                          child: Image.asset(
                            AppAssets.userIcon,
                            height: 20,
                            fit: BoxFit.contain,
                          ),
                        ),
                        // controller: authProvider.nameController,
                      ),
                      // Email
                      BahamasTextFormField(
                        controller: mpTeamProvider.emailController,
                        label: "Email Address",
                        hintText: "Enter Email address",
                        inputFormatters: [LengthLimitingTextInputFormatter(25)],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          } else if (!value.contains('@')) {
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
                        // controller: authProvider.emailController,
                      ),
                      // Role
                      SizedBox(
                        height: 20.h,
                      ),
                      BahamasTextWidget(
                          text: "Select Member Role", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                      SizedBox(height: 10.h),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              blurRadius: 4,
                              offset: Offset(0, 0),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child:CustomDropdown(
                              validator: (selected) =>
                              selected == null ? "Please select a role" : null,
                              items: [
                                'Radio',
                                'Marketing',
                                'Social Media',
                              ], onChanged: (p0) {
                              log("this is selected value $p0");
                              mpTeamProvider.roleController.text = p0!;
                              mpTeamProvider.selectedRole = p0;
                              // mpTeamProvider.setSelectedRole(p0!);
                            },)
                          // DropdownButton(
                          //   hint: Text('Radio'),
                          //   isExpanded: true,
                          //   underline: SizedBox(),
                          //   value:'',
                          //   icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 27.r),
                          //   items: [
                          //
                          //   ],
                          //   onChanged: (value) {
                          //
                          //   },
                          // ),
                        ),
                      ),

                      // BahamasTextFormField(
                      //   label: "Assign Role",
                      //   hintText: "Enter Role",
                      //   inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      //   // prefixIcon: Container(
                      //   //   padding: EdgeInsets.symmetric(vertical: 14),
                      //   //   height: 40,
                      //   //   child: Image.asset(
                      //   //     AppAssets.mailIcon,
                      //   //     height: 20,
                      //   //     fit: BoxFit.contain,
                      //   //   ),
                      //   // ),
                      //   // controller: authProvider.emailController,
                      // ),
                      SizedBox(
                        height: h * 0.8,
                      ),
                      BahamasButton(
                        height: 55,
                        radius: BorderRadius.circular(98),
                        width: MediaQuery.of(context).size.width,
                        onTap: () {
                          // _formKey.currentState?.validate();
                          // log(mpTeamProvider.selectedRole);
                          final model =  MpTeamAddEditModel(
                            email: mpTeamProvider.emailController.text,
                            name: mpTeamProvider.nameController.text,
                            role: mpTeamProvider.roleController.text,
                          );
                          mpTeamProvider.addOrEditMember(model);
                        },
                        textSize: 16,
                        buttonText: "Add Team Member",
                      ),
                    ],
                  ),
                );
              },),

            );
          },),

        ],
      ),
    );
  }
}
