import 'dart:developer';
import 'dart:io';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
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

  selectTime(BuildContext context, bool isWorkIn) async {
    final provider = Provider.of<ProfileProvider>(context, listen: false);
    final TimeOfDay? newTime = await showTimePicker(
      context: context,
      initialTime: isWorkIn ? provider.workInSelected : provider.selectedTime,
    );

    if (newTime != null) {
      // provider.setTime(newTime);
      // provider.workIn = newTime.toString();
      // setState(() {
      //   selectedTime = newTime;
      // });
      final formated = newTime.format(context);
      log("new time ${newTime.toString()} formated time : $formated");

      return formated;
    }
  }

  @override
  void initState() {
    final profileProvider = context.read<ProfileProvider>();
    // profileProvider;
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // final authProvider = context.read<AuthenticationProvider>();
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      profileProvider.fetchProfile();
      profileProvider.setProfileFields();
// final profile = profileProvider.profile?.data;
// profileProvider.emailController.text = profile!.email!;
// profileProvider.fullNameCController.text = profile.name!;
// profileProvider.bio = profile.bio!;

      //
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<ProfileProvider>();
    controller.countryCodeController.text = controller.countryCode.isEmpty ? "+1242" :  controller.countryCode;
    return Scaffold(
      appBar: CommonAppbar(title: "My Profile"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Consumer<ProfileProvider>(
            builder: (BuildContext context, profileProvider, Widget? child) {
              final profile = profileProvider.profile?.data;

              return RefreshIndicator(
                onRefresh: () => profileProvider.fetchProfile(),
                child: Column(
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
                                border: Border.all(
                                    color: AppColors.primary.withOpacity(0.3),
                                    width: 2),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: CachedNetworkImage(
                                  imageUrl: profile?.image ?? "",
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    height: 100,
                                    width: 100,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 50,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 4,
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle),
                                child: GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 15..w,
                                              vertical: 30.h),
                                          backgroundColor: AppColors.white,
                                          content: SizedBox(
                                            height: 130.h,
                                            child: Consumer<ProfileProvider>(
                                              builder: (BuildContext context,
                                                  controller, Widget? child) {
                                                return Column(
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        controller
                                                            .getImageCamera(
                                                                context);
                                                        Navigator.pop(context);
                                                      },
                                                      child: Container(
                                                        height: 55.h,
                                                        width: double.infinity,
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.r),
                                                            color: AppColors
                                                                .primary,
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .greyD0D0)),
                                                        child: Center(
                                                          child:
                                                              BahamasTextWidget(
                                                                  text:
                                                                      "Camera",
                                                                  fontSize:
                                                                      15.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  color: AppColors
                                                                      .white),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(height: 20.h),
                                                    InkWell(
                                                      onTap: () {
                                                        controller
                                                            .getImageGallery(
                                                                context);
                                                        Navigator.pop(context);
                                                      },
                                                      child: Container(
                                                        height: 55.h,
                                                        width: double.infinity,
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.r),
                                                            color: AppColors
                                                                .primary,
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .greyD0D0)),
                                                        child: Center(
                                                          child:
                                                              BahamasTextWidget(
                                                                  text:
                                                                      "Gallery",
                                                                  fontSize:
                                                                      15.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  color: AppColors
                                                                      .white),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                );
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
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
                      inputFormatters: [LengthLimitingTextInputFormatter(15),
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),

                      ],
                    ),
                    BahamasTextFormField(
                      controller: profileProvider.emailController,
                      label: "Email Address",
                      hintText: "Enter Your Email",
                      readOnly: true,
                      inputFormatters: [LengthLimitingTextInputFormatter(15),
                      ],
                    ),
                    BahamasTextFormField(
                      autoValidateMode: AutovalidateMode.disabled,
                      controller: profileProvider.bioController,
                      label: "Bio",
                      hintText: "Enter Your Bio .....",
                      maxLines: 5,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(
                        text: "Mobile Number",
                        color: AppColors.blackBlue,
                        fontSize: 14.sp,

                        fontWeight: FontWeight.w600),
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
                              initialSelection: profileProvider.countryCode.isEmpty ? "+1242" : profileProvider.countryCode,
                              showCountryOnly: false,
                              showOnlyCountryWhenClosed: false,
                              alignLeft: false,
                              backgroundColor: AppColors.white,
                              dialogBackgroundColor: AppColors.white,
                              flagWidth: 21.w,
                              searchPadding: EdgeInsets.zero,
                              onChanged: (value) {
                                profileProvider
                                    .setCountryCode(value.dialCode.toString());
                                // context.read<MyProfileProvider>().countryCodeController.text = (value.dialCode ?? "").toString();
                              },
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          flex: 2,
                          child: BahamasTextFormField(
                            autoValidateMode: AutovalidateMode.disabled,

                            controller: profileProvider.phoneNumberController,
                            keyboardType: TextInputType.phone,
                            hintText: "Enter Your Phone Number",


                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10)
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(
                        text: "Working Hours",
                        color: AppColors.blackBlue,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                    SizedBox(height: 10.h),
                    Consumer(
                      builder: (context, value, child) {
                        return Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: BahamasTextFormField(
                                controller: profileProvider.workInController,
                                readOnly: true,
                                isValidator: false,
                                label: "In",
                                suffixIcon: InkWell(
                                    onTap: () async {
                                      final String time =
                                          await selectTime(context, true);
                                      profileProvider.setInTime(time);
                                    },
                                    child: Icon(Icons.access_time)),
                                // hintText: profileProvider.workIn,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              flex: 1,
                              child: BahamasTextFormField(
                                readOnly: true,
                                controller: profileProvider.workOutController,
                                isValidator: false,
                                label: "Out",
                                // hintText: profileProvider.workOutTime,

                                suffixIcon: InkWell(
                                    onTap: () async {
                                      final String time =
                                          await selectTime(context, false);
                                      if (time != null)
                                        profileProvider.setOutTime(time);
                                    },
                                    child: Icon(Icons.access_time)),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        BahamasTextWidget(
                            text: "Break Time :  ",
                            color: AppColors.blackBlue,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                        BahamasTextWidget(
                            text: "1 Hour",
                            color: AppColors.grey,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(
                        text: "Government ID",
                        color: AppColors.blackBlue,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                    SizedBox(height: 20.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: CachedNetworkImage(
                        imageUrl: profileProvider.governmentID ?? "",
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) => SizedBox(
                          child: BahamasTextWidget(
                              text: "No Government ID Available.",
                              color: AppColors.blackBlue,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400),
                        ),
                        placeholder: (context, url) => Center(
                          child: Padding(
                              padding: EdgeInsets.all(8),
                              child: CircularProgressIndicator()),
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    profileProvider.isLoading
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
                              profileProvider.updateProfile(context);
                            },
                            buttonText: 'Save Change'),
                    SizedBox(height: 40.h)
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
