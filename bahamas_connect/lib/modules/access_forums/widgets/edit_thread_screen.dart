import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditThreadScreen extends StatefulWidget {
  const EditThreadScreen({super.key});

  @override
  State<EditThreadScreen> createState() => _EditThreadScreenState();
}

class _EditThreadScreenState extends State<EditThreadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Edit thread'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SizedBox(
          height: 60.h,
          child: Row(
            children: [
              Expanded(
                  child: BahamasTextFormField(
                hintText: 'Type a message...',
                prefixIcon: Icon(Icons.search),
              )),
              SizedBox(width: 10),
              InkWell(
                onTap: () {},
                child: Container(
                  height: 50.h,
                  width: 50.w,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.primary),
                  child: Center(
                    child: Icon(Icons.send_rounded, color: AppColors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(borderRadius: BorderRadius.circular(35.r), child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                  SizedBox(width: 7.w),
                  BahamasTextWidget(text: "Guy Hawkins", color: AppColors.blackBlue, fontSize: 15.sp, fontWeight: FontWeight.w700),
                  SizedBox(width: 5.w),
                  Image.asset(AppAssets.iconRightBg, width: 14.w, height: 14.w),
                ],
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(.08),
                  border: Border.all(color: AppColors.secondary, width: 1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(
                        text:
                            "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus et ullamcorper praesent. Quam lorem nisi lobortis sed diam. Mi adipiscing amet enim metus eget senectus lacus.",
                        textAlign: TextAlign.start,
                        color: AppColors.grey,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
