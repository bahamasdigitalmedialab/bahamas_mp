import 'dart:io';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/my_profile/provider/my_profile_provider.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateNewEventScreen extends StatefulWidget {
  const CreateNewEventScreen({super.key});

  @override
  State<CreateNewEventScreen> createState() => _CreateNewEventScreenState();
}

class _CreateNewEventScreenState extends State<CreateNewEventScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Create new event'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BahamasTextWidget(text: "Select Category", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
              SizedBox(height: 10.h),
              Consumer<PollsProvider>(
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
                        hint: Text('Select category'),
                        isExpanded: true,
                        underline: SizedBox(),
                        value: controller.category,
                        icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 27.r),
                        items: controller.categoryList.map((area) {
                          return DropdownMenuItem(
                              value: area,
                              child: Text(
                                area.toString(),
                                style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ));
                        }).toList(),
                        onChanged: (value) {
                          controller.changeCategory((value ?? "").toString());
                        },
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 10.h),
              BahamasTextFormField(
                label: "Event Title",
                hintText: "Enter Event Title",
              ),
              BahamasTextFormField(
                label: "Place or Venue",
                hintText: "Enter place or venue",
                suffixIcon: Padding(
                  padding: EdgeInsets.all(11.r),
                  child: Image.asset(AppAssets.iconLocation, width: 24.w, height: 24.w),
                ),
              ),
              BahamasTextFormField(
                label: "Date & Time (Start to Stop)",
                hintText: "Enter date & time",
              ),
              BahamasTextFormField(
                label: "Event Description",
                hintText: "Enter event description",
                maxLines: 5,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(text: "Upload images", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
              SizedBox(height: 10.h),
              Consumer<MyProfileProvider>(
                builder: (BuildContext context, controller, Widget? child) {
                  return InkWell(
                    onTap: () {
                      controller.getUploadGallery(context);
                    },
                    child: Container(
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
                      child: Column(
                        children: [
                          Container(
                            height: 50.h,
                            width: 50.h,
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: controller.uploadImagePath != null
                                  ? ClipRRect(borderRadius: BorderRadius.circular(100.r), child: Image.file(File(controller.uploadImagePath!.path), fit: BoxFit.cover, height: 50.w, width: 50.w))
                                  : Icon(
                                      Icons.file_upload_outlined,
                                      color: AppColors.white,
                                    ),
                            ),
                          ),
                          hSizedBox1,
                          BahamasTextWidget(
                            text: "Upload Images",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackBlue,
                          ),
                          hSizedBox1,
                          BahamasTextWidget(
                            text: "jpeg, png",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.grey,
                          ),
                        ],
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
                  buttonText: 'Create Event'),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
