import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PolicyDetailsScreen extends StatefulWidget {
  const PolicyDetailsScreen({super.key});

  @override
  State<PolicyDetailsScreen> createState() => _PolicyDetailsScreenState();
}

class _PolicyDetailsScreenState extends State<PolicyDetailsScreen> {
  List categoryList = ["News", "Article", "Policy", "Privacy"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Policy details'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BahamasTextWidget(text: "Privacy & Policy", color: AppColors.blackBlue, fontSize: 16.sp, fontWeight: FontWeight.w700),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                    decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(28.r)),
                    child: Center(
                      child: BahamasTextWidget(text: "Published", color: AppColors.white, fontSize: 10.sp, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
                decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(10.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(borderRadius: BorderRadius.circular(35.r), child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                        SizedBox(width: 10.w),
                        BahamasTextWidget(text: "Sarah Thompson", color: AppColors.blackBlue, fontSize: 12.sp, fontWeight: FontWeight.w600),
                        Spacer(),
                        BahamasTextWidget(text: "(Transport Department)", color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(text: "Policy Description", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                    BahamasTextWidget(
                        text:
                            " Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
                        color: AppColors.grey,
                        textAlign: TextAlign.justify,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(text: "Policy Content", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                    BahamasTextWidget(
                        text:
                            " Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus"
                            " Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus",
                        color: AppColors.grey,
                        textAlign: TextAlign.justify,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(text: "Category Tags", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                    SizedBox(height: 10.h),
                    SizedBox(
                      height: 27.h,
                      child: ListView.builder(
                        itemCount: categoryList.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          var categoryData = categoryList[index];
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 21.w),
                            margin: EdgeInsets.only(right: 10.w),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r), color: AppColors.white),
                            child: Center(
                              child: BahamasTextWidget(text: categoryData, color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Effective Date", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
                            SizedBox(width: 5.w),
                            BahamasTextWidget(text: "28 Feb, 2025 11:30 AM", textAlign: TextAlign.start, color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500)
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Last Update", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
                            SizedBox(width: 5.w),
                            BahamasTextWidget(text: "28 Feb, 2025 11:30 AM", textAlign: TextAlign.start, color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500)
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
