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
import '../provider/mp_team_add_edit_model.dart';

class AddMemberScreen extends StatefulWidget {

  const AddMemberScreen({super.key});

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final _formKey = GlobalKey<FormState>();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // context.read<MpTeamProvider>().fetchMpTeam();
      final mpTeamProvider = Provider.of<MpTeamProvider>(context, listen: false);
      mpTeamProvider.clearController();

    });
  }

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
  autovalidateMode: AutovalidateMode.disabled,
  key: _formKey,
  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Full name
      BahamasTextFormField(
        autoValidateMode: AutovalidateMode.disabled,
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
        autoValidateMode: AutovalidateMode.disabled,
        controller: mpTeamProvider.emailController,
        label: "Email Address",
        hintText: "Enter Email address",
        keyboardType: TextInputType.emailAddress,
        inputFormatters: [LengthLimitingTextInputFormatter(50)],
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
            child:
            CustomDropdown<String>.multiSelect(
hintText: "Select Role",

 onListChanged: (values) {
   log("Selected roles: $values");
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
      mpTeamProvider.isLoading ?  Center(child: CircularProgressIndicator(),):BahamasButton(
        height: 55,
        radius: BorderRadius.circular(98),
        width: MediaQuery.of(context).size.width,
        onTap: () {

          // _formKey.currentState?.validate();
          // log(mpTeamProvider.selectedRole);
          if(_formKey.currentState?.validate() ?? false) {
            final List<String> selectedRoles = mpTeamProvider.roleMultiSelectController.value;
            final model = MpTeamAddEditModel(
              email: mpTeamProvider.emailController.text,
              name: mpTeamProvider.nameController.text,
              roles: mpTeamProvider.selectedMultiRole,
            );
            if(mpTeamProvider.selectedMultiRole.isEmpty) {
              Utils.toastMessage("Please Select Role for Member");

            }
            if(mpTeamProvider.selectedMultiRole.isNotEmpty){
              mpTeamProvider.addTeamMember(model);
            }
          }},
        textSize: 16,
        buttonText: "Add Team Member",
      )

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

