import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({super.key});

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Add New Team Member"),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                // Full name
                BahamasTextFormField(
                  label: "Full Name",
                  hintText: "Enter full name",
                  inputFormatters: [LengthLimitingTextInputFormatter(25)],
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
                  // controller: authProvider.emailController,
                ),
                // Role
                BahamasTextFormField(
                  label: "Assign Role",
                  hintText: "Enter Role",
                  inputFormatters: [LengthLimitingTextInputFormatter(25)],
                  // prefixIcon: Container(
                  //   padding: EdgeInsets.symmetric(vertical: 14),
                  //   height: 40,
                  //   child: Image.asset(
                  //     AppAssets.mailIcon,
                  //     height: 20,
                  //     fit: BoxFit.contain,
                  //   ),
                  // ),
                  // controller: authProvider.emailController,
                ),
                SizedBox(
                  height: h * 0.8,
                ),
                BahamasButton(
                  height: 55,
                  radius: BorderRadius.circular(98),
                  width: MediaQuery.of(context).size.width,
                  onTap: () {},
                  textSize: 16,
                  buttonText: "Add Team Member",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
