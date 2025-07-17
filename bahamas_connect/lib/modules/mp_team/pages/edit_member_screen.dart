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
import '../../../core/utils/utils.dart';
import '../mp_team_list_model.dart';
import '../provider/mp_team_add_edit_model.dart';

class EditMemberScreen extends StatefulWidget {
final MpTeam model;
  EditMemberScreen({super.key,required this.model});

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
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mpTeamProvider = context.read<MpTeamProvider>();
      mpTeamProvider.nameController.text = widget.model.name;
      mpTeamProvider.roleController.text = widget.model.type;
      mpTeamProvider.emailController.text = widget.model.email;
      // mpTeamProvider.roleMultiSelectController.add("Issue Manager");
      // mpTeamProvider.roleMultiSelectController.clear();
      mpTeamProvider.roleMultiSelectController = MultiSelectController(widget.model.roles);
mpTeamProvider.selectedMultiRole = mpTeamProvider.roleMultiSelectController.value;
// mpTeamProvider.roleMultiSelectController.value = widget.model.roles;
      mpTeamProvider.setSelectedValue(widget.model.roles);
      log("this is controllers value ${mpTeamProvider.roleMultiSelectController.value}");
      // context.read<ProfileProvider>().fetchProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Edit Team Member"),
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
keyboardType: TextInputType.emailAddress,
                        hintText: mpTeamProvider.emailController.text,
                        inputFormatters: [LengthLimitingTextInputFormatter(25)],
                        readOnly: true,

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
                          text: "Assign Role", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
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
                            child:  CustomDropdown<String>.multiSelect(
                              // multiSelectController: mpTeamProvider.roleMultiSelectController,
                              initialItems: mpTeamProvider.selectedMultiRole,
// initialItems: mpTeamProvider.roleMultiSelectController.value,
                              hintText: "Select Role",

                              onListChanged: (values) {
log("$values selected");
                                mpTeamProvider.selectedMultiRole = values;
                                log("Selected roles: ${mpTeamProvider.selectedMultiRole}");// Make sure you have this field
                              },

                              // controller: mpTeamProvider.roleMultiSelectController,
                              listValidator: (selected) =>
                              selected == null ? "Please select a role" : null,
                              items: mpTeamProvider.memberRole,
                              //   onChanged: (p0) {
                              //   log("this is selected value $p0");
                              //   mpTeamProvider.roleController.text = p0!;
                              //   mpTeamProvider.selectedRole = p0;
                              //   // mpTeamProvider.setSelectedRole(p0!);
                              // },
                            )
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
                        height: h * 0.3,
                      ),
                      mpTeamProvider.isLoading ? Center(child: CircularProgressIndicator(),):BahamasButton(
                        height: 55,
                        radius: BorderRadius.circular(98),
                        width: MediaQuery.of(context).size.width,
                        onTap: () {
                          // _formKey.currentState?.validate();
                          // log(mpTeamProvider.selectedRole);
                          // final model =  MpTeamAddEditModel(
                          //   email: mpTeamProvider.emailController.text,
                          //   name: mpTeamProvider.nameController.text,
                          //   role: mpTeamProvider.roleController.text,
                          // );
                          if(mpTeamProvider.selectedMultiRole.isEmpty){
                            Utils.toastMessage("Please Select Role for Member");
                          }
                          if(mpTeamProvider.selectedMultiRole.isNotEmpty) {
                            final model = MpTeamAddEditModel(
                              email: mpTeamProvider.emailController.text,
                              name: mpTeamProvider.nameController.text,
                              roles: mpTeamProvider.selectedMultiRole,
                            );
                            //   final email= mpTeamProvider.emailController.text;
                            //  final  name=  mpTeamProvider.nameController.text;
                            // final  role = mpTeamProvider.roleController.text;

                            log("this is member Id ${widget.model.id}");
                            mpTeamProvider.editTeamMember(
                                model, widget.model.id);
                          }
                          // mpTeamProvider.editTeamMember(model,widget.model.id);
                        },

                        textSize: 16,
                        buttonText: "Edit Team Member",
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
