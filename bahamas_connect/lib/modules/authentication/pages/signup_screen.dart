import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:bahamas_connect/modules/authentication/provider/imagepicker_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/services/local/local_config.dart';
import '../../../components/bahamas_dropdown.dart';
import '../../../core/services/repository/auth_repository.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/utils.dart';
import '../../constituency/provider/constituency_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // final authenticationProvider = Provider.of<AuthenticationProvider>(navKey.currentContext!, listen: false);
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final authProvider =
          Provider.of<AuthenticationProvider>(context, listen: false);
      authProvider.clearController();
      final constituencyProvider =
          Provider.of<ConstituencyProvider>(context, listen: false);
      await constituencyProvider.fetchConstituencies(context);
      //
    });
  }

  // File? _imageFile;
  // Future<void> _pickImage(ImageSource source) async {
  //   final picker = ImagePicker();
  //   final pickedFile = await picker.pickImage(source: source);
  //
  //   if (pickedFile != null) {
  //     final file = File(pickedFile.path);
  //
  //     print("📷 Selected file: $file");
  //     print("📂 File path: ${file.path}");
  //
  //     setState(() {
  //       _imageFile = file;
  //     });
  //
  //     // Call the repository to upload the image
  //     AuthRepository authRepo = AuthRepository();
  //     ApiResponse response = await authRepo.updateProfileImage(file);
  //     response = response;
  //     // Print full response for debugging
  //     print("✅ Status: ${response.status}");
  //     print("📝 Message: ${response.message}");
  //   } else {
  //     print('⚠️ No image selected.');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final constProvider =
        Provider.of<ConstituencyProvider>(context, listen: true);
    final imageProvider =
        Provider.of<ImagePickerProvider>(context, listen: true);
    // final authProvider =  Provider.of<AuthenticationProvider>(context,listen: true);

    // final constProvider =   context.read<ConstituencyProvider>();
    final signupFormKey = GlobalKey<FormState>();
    final String? uploadedImageUrl =
        sp?.getString(LocalConfig.uploadGovernmentID) ?? "";
    // Consumer<AuthenticationProvider>(builder: (context, authenticationProvider, child)
    return Scaffold(body: SingleChildScrollView(
      child: Consumer<AuthenticationProvider>(
        builder: (context, authProvider, child) {
          return Form(
            key: signupFormKey,
            child: Column(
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
                        text: "Sign up",
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackBlue,
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        text:
                            "Sign up to get started. Fill in your details for Signup",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey,
                      ),
                      hSizedBox2,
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
                        controller: authProvider.nameController,
                      ),
                      // Email
                      BahamasTextFormField(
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
                        autoValidateMode: AutovalidateMode.disabled,
                        label: "Email Address",
                        hintText: "Enter Email address",
                        inputFormatters: [LengthLimitingTextInputFormatter(35)],
                        keyboardType: TextInputType.emailAddress,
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
                      Consumer<ConstituencyProvider>(
                        builder: (context, constituencyProvider, child) {
                          return BahamasDropDown(
                            items: constituencyProvider.constituencyNames,
                            hintText: constituencyProvider
                                    .constitencyController.value!.isEmpty
                                ? "Select Constituency"
                                : constituencyProvider
                                    .constitencyController.value,
                            label: BahamasTextWidget(
                              text: "Constituency",
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackBlue,
                            ),
                            textEditingController:
                                constituencyProvider.constitencyController,
                            onChanged: (value) {
                              // Handle selected item
                              print("Selected Constituency: $value");
                              final selected = constituencyProvider
                                  .constituencies
                                  .firstWhere((c) => c.name == value);
                              constituencyProvider.constitencyController.value =
                                  selected.name;
                              constProvider
                                  .setSelectedConstituency(selected.name);
                              sp?.putString(
                                  LocalConfig.selectConstituency, selected.id);
                              constituencyProvider
                                  .setSelectedConstituency(value!);
                              constituencyProvider.setConSelected(true);
                              print(
                                  "Selected ID: ${selected.id} && controller value ==> ${constituencyProvider.constitencyController.value}");
                            },
                          );
                        },
                      ),

                      // Password
                      // BahamasTextFormField(
                      //   label: "Enter Password",
                      //   hintText: "Enter your password",
                      //   inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      //   validator: (value) {
                      //     RegExp regex =
                      //     RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*[\W_]).{8,}$');
                      //     if (value!.isEmpty) {
                      //       return 'Please enter password';
                      //     } else {
                      //       if (!regex.hasMatch(value)) {
                      //         return 'Enter valid password [password Must Contain 1 UpperCase 1 Lower Case And Minimm 8 Character]';
                      //       } else {
                      //         return null;
                      //       }
                      //     }
                      //   },
                      //   prefixIcon: Container(
                      //     padding: EdgeInsets.symmetric(vertical: 14),
                      //     height: 40,
                      //     child: Image.asset(
                      //       AppAssets.lockIcon,
                      //       height: 20,
                      //       fit: BoxFit.contain,
                      //     ),
                      //   ),
                      //   isPassword: true,
                      //   obscureText: authProvider.isPasswordObscured,
                      //   onVisibilityIconTap: () {
                      //     authProvider.togglePasswordVisibility();
                      //   },
                      //   controller: authProvider.passwordController,
                      // ),
                      // //Confirm Password
                      // BahamasTextFormField(
                      //   label: "Enter confirm Password",
                      //   hintText: "Confirm Password",
                      //   inputFormatters: [LengthLimitingTextInputFormatter(25)],
                      //   prefixIcon: Container(
                      //     padding: EdgeInsets.symmetric(vertical: 14),
                      //     height: 40,
                      //     child: Image.asset(
                      //       AppAssets.lockIcon,
                      //       height: 20,
                      //       fit: BoxFit.contain,
                      //     ),
                      //   ),
                      //   isPassword: true,
                      //   obscureText: authProvider.isConfirmPasswordObscured,
                      //   onVisibilityIconTap: () {
                      //     authProvider.toggleConfirmPasswordVisibility();
                      //   },
                      //   controller: authProvider.confirmPasswordController,
                      // ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Consumer<ImagePickerProvider>(
                            builder: (context, imageProvider, child) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (authProvider.imageFile != null)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: Image.file(
                                          authProvider.imageFile!,
                                          height: 100),
                                    ),

                                  // Builder(
                                  //   builder: (context) {
                                  //     return BahamasButton(onTap: () {
                                  //     final image = sp?.getString(LocalConfig.uploadGovernmentID);
                                  //       log("imageUrl ${authProvider.uploadedImageUrl}");
                                  //     }, buttonText: "image");
                                  //   }
                                  // ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        right: 12, top: 6, bottom: 8),
                                    child: BahamasTextWidget(
                                      text: "Upload government ID",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.blackBlue,
                                    ),
                                  ),
                                  Container(
                                    width: w,
                                    padding: EdgeInsets.all(20),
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
                                    child: InkWell(
                                      onTap: () {
                                        // imageProvider
                                        //     .pickImage(ImageSource.gallery);
                                        authProvider.pickImage(ImageSource.gallery);
                                      },
                                      child: Column(
                                        children: [
                                          Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              color: AppColors.secondary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.file_upload_outlined,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ),
                                          hSizedBox1,
                                          BahamasTextWidget(
                                            text: "Upload Government ID",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.blackBlue,
                                          ),
                                          hSizedBox1,
                                          BahamasTextWidget(
                                            text: "jpeg, png, pdf, doc",
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.grey,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),

                          hSizedBox2,
                          Consumer(
                            builder: (context, value, child) {
                              return Row(
                                children: [
                                  Checkbox(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                    ),
                                    side: BorderSide(
                                      color: AppColors.black,
                                      width: 1.5,
                                    ),
                                    activeColor: AppColors.brightGreen,
                                    value: authProvider.tcPP,
                                    onChanged: (bool? value) {
                                      authProvider.agreeTermsCPP();
                                    },
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        debugPrint("terms condition on tap");
                                        Navigator.pushNamed(context,
                                            AppRoutes.termsAndPoliciesScreen);
                                      },
                                      child: RichText(
                                          text: TextSpan(children: [
                                        TextSpan(
                                            text:
                                                "By registering you accept our ",
                                            style: GoogleFonts.montserrat(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.black,
                                                height: 1.5)),
                                        TextSpan(
                                            text: "Terms of Services",
                                            style: GoogleFonts.montserrat(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.black,
                                                height: 1.5),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {}),
                                        TextSpan(
                                            text: " & ",
                                            style: GoogleFonts.montserrat(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.black,
                                                height: 1.5)),
                                        TextSpan(
                                            text: "Privacy Policy",
                                            style: GoogleFonts.montserrat(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.black,
                                                height: 1.5),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {}),
                                      ])),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),

                          hSizedBox2,
                          authProvider.isButtonLoading
                              ? Center(
                                  child: CircularProgressIndicator(),
                                )
                              : BahamasButton(
                                  height: 60,
                                  radius: BorderRadius.circular(98),
                                  width: MediaQuery.of(context).size.width,
                                  onTap: () async {
                                    // authProvider
                                    if (signupFormKey.currentState
                                            ?.validate() ??
                                        false) {
                                      authProvider.setUseForValue('SignUp');
                                      log("sign up clicked");

                                      log('this is MP\'s  FullName ${authProvider.nameController.text}');
                                      log('this is MP\'s  Email Address ${authProvider.emailController.text}');
                                      log('this is MP\'s  password ${authProvider.passwordController.text}');
                                      log('this is MP\' user For Value ${authProvider.userForValue}');
                                      log('this is uploaded image url $uploadedImageUrl');
                                      if (constProvider.isConSelected ==
                                          false) {
                                        Utils.toastMessage(
                                            "please Select your Constituency");
                                      } else if (authProvider.imageFile ==
                                          null) {
                                        Utils.toastMessage(
                                            "Please Upload Your Id");
                                      } else if (authProvider.tcPP == false) {
                                        Utils.toastMessage(
                                            "Please Check Term & Policy");
                                      } else {
                                        await authProvider.sendOtp();
                                      }
                                    }

                                    // await authProvider.signUp();

                                    // Navigator.pushNamed(
                                    //     context, AppRoutes.otpVerification);
                                  },
                                  buttonText: "Continue",
                                ),
                          // hSizedBox2,
                          // Center(
                          //   child: InkWell(
                          //     onTap: () {
                          //
                          //     },
                          //     child: BahamasTextWidget(
                          //       text: "Continue as Guest",
                          //       decoration: TextDecoration.underline,
                          //     ),
                          //   ),
                          // ),
                          hSizedBox2,
                          Center(
                            child: RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: "Already have an account? ",
                                  style: GoogleFonts.montserrat(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.black,
                                      height: 1.5)),
                              TextSpan(
                                  text: "Sign In",
                                  style: GoogleFonts.montserrat(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.black,
                                      height: 1.5),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      authProvider.clearController();
                                      Navigator.pushNamed(
                                          context, AppRoutes.signin);
                                    }),
                            ])),
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).padding.bottom,
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    ));
  }
}
