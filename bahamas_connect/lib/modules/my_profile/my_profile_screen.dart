import 'dart:io';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/my_profile/provider/my_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  late MyProfileProvider myProfileProvider;
  @override
  void initState() {
   final  profileProvider = context.read<ProfileProvider>();
   // profileProvider;
    // TODO: implement initState
    super.initState();
   WidgetsBinding.instance.addPostFrameCallback((_) async {

     // final authProvider = context.read<AuthenticationProvider>();
     final profileProvider = Provider.of<ProfileProvider>(context, listen: false);

final profile = profileProvider.profile?.data;
profileProvider.emailController.text = profile!.email!;
profileProvider.fullNameCController.text = profile.name!;



     //
   });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<ProfileProvider>();
    return Scaffold(
      appBar: CommonAppbar(title: "My Profile"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Consumer<ProfileProvider>(
            builder: (BuildContext context, profileProvider, Widget? child) {
              final profile = profileProvider.profile?.data;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 103,
                      width: 103,
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: controller.imagePath != null
                                  ? Image.file(
                                      File(controller.imagePath!.path),
                                      fit: BoxFit.cover,
                                      height: 100,
                                      width: 100,
                                    )
                                  : Image.asset(
                                      AppAssets.user1,
                                      height: 100,
                                      width: 100,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 4,
                            child: InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) {
                                    return ListView(
                                      shrinkWrap: true,
                                      children: [
                                        SizedBox(height: 10.h),
                                        Center(
                                          child: Container(height: 3.h, width: 40.w, color: AppColors.blackBlue),
                                        ),
                                        SizedBox(height: 25.h),
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    controller.getImageCamera(context);
                                                  },
                                                  child: Container(
                                                    height: 45.h,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary,
                                                      borderRadius: BorderRadius.circular(10.r),
                                                    ),
                                                    child: Center(
                                                      child: Text("Camera", style: GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w600, color: AppColors.white)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10.w),
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    controller.getImageGallery(context);
                                                  },
                                                  child: Container(
                                                    height: 45.h,
                                                    decoration: BoxDecoration(
                                                      color: AppColors.primary,
                                                      borderRadius: BorderRadius.circular(10.r),
                                                    ),
                                                    child: Center(
                                                      child: Text("Gallery", style: GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w600, color: AppColors.white)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 50.h),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  color: AppColors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  BahamasTextFormField(
controller: profileProvider.fullNameCController,
                    label: "Full Name",
                    hintText: "Enter Your Name",
                    inputFormatters: [LengthLimitingTextInputFormatter(15)],
                  ),
                  BahamasTextFormField(
                    controller: profileProvider.emailController,
                    label: "Email Address",
                    hintText: "Enter Your Email",
                    inputFormatters: [LengthLimitingTextInputFormatter(15)],
                  ),
                  BahamasTextFormField(
                    controller: profileProvider.bioController,
                    label: "Bio",
                    hintText: "Enter Your Bio .....",
                    maxLines: 5,
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                  ),
                  SizedBox(height: 20.h),
                  BahamasTextWidget(
                      text: "Mobile Number", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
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
                          child: CountryCodePicker(
                            padding: EdgeInsets.zero,
                            margin: EdgeInsets.only(right: 5.w),
                            initialSelection: '+965',
                            showCountryOnly: false,
                            showOnlyCountryWhenClosed: false,
                            alignLeft: false,
                            backgroundColor: AppColors.white,
                            dialogBackgroundColor: AppColors.white,
                            flagWidth: 21.w,
                            searchPadding: EdgeInsets.zero,
                            onChanged: (value) {
                              context.read<MyProfileProvider>().countryCodeController.text = (value.dialCode ?? "").toString();
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        flex: 2,
                        child: BahamasTextFormField(
                          hintText: "Enter Your Phone Number",
                          inputFormatters: [LengthLimitingTextInputFormatter(15)],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  BahamasTextWidget(text: "Working Hours", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: BahamasTextFormField(
                          label: "In",
                          hintText: "09:00:00 AM",
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        flex: 1,
                        child: BahamasTextFormField(
                          label: "Out",
                          hintText: "07:00:00 PM",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      BahamasTextWidget(text: "Break Time :  ", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                      BahamasTextWidget(text: "1 Hour", color: AppColors.grey, fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  SizedBox(height: 20.h),
                  BahamasTextWidget(text: "Area of Focus", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),
                  Consumer<ProfileProvider>(
                    builder: (BuildContext context, controller, Widget? child) {
                      return Container(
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
                          child: DropdownButton(
                            hint: Text('Area of Focus'),
                            isExpanded: true,
                            underline: SizedBox(),
                            value: controller.areaName,
                            icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 31.r),
                            items: controller.areaNameList.map((area) {
                              return DropdownMenuItem(value: area, child: Text(area.toString()));
                            }).toList(),
                            onChanged: (value) {
                              controller.selectArea((value ?? "").toString());
                            },
                          ),
                        ),
                      );
                    },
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
                      buttonText: 'Save Change'),
                  SizedBox(height: 40.h)
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
