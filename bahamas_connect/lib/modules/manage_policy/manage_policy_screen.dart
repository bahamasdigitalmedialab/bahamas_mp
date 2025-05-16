import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ManagePolicyScreen extends StatelessWidget {
  const ManagePolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
          title: "Manage Policy",
          actions: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Image.asset(
              AppAssets.iconManageFilter,
              width: 48.w,
              height: 48.w,
            ),
          )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
          padding: EdgeInsets.only(left: 60.w, right: 60.w, bottom: 40.h),
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.addNewPolicyScreen);
            },
            child: Container(
              height: 40.h,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(50.r), color: AppColors.secondary),
              child: Center(
                  child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 28, color: AppColors.white),
                  SizedBox(width: 7.w),
                  BahamasTextWidget(
                    text: "ADD NEW POLICY",
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  )
                ],
              )),
            ),
          )),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: ListView.builder(
          itemCount: 3,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(10.r),
              margin: EdgeInsets.only(bottom: 20.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: Offset(0, 0),
                  ),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      BahamasTextWidget(text: "Privacy & Policy", color: AppColors.blackBlue, fontSize: 16.sp, fontWeight: FontWeight.w700),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                        decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(28.r)),
                        child: Center(
                          child: BahamasTextWidget(text: "Published", color: AppColors.white, fontSize: 10.sp, fontWeight: FontWeight.w700),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      GestureDetector(onTap: () {}, child: Image.asset(AppAssets.iconPopUpMenu, width: 20.w, height: 20.h))
                    ],
                  ),
                  SizedBox(height: 8.h),
                  BahamasTextWidget(
                      text: "Lorem ipsum dolor sit amet consectetur. Scelerisque nibh tincidunt volutpat praesent...",
                      textAlign: TextAlign.start,
                      color: AppColors.grey,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500),
                  SizedBox(height: 8.h),
                  Divider(color: AppColors.black.withOpacity(.1)),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      ManageDateAndText(date: '28 Feb, 2025 11:30 AM', text: 'Effective date'),
                      SizedBox(width: 10.w),
                      ManageDateAndText(date: '28 Feb, 2025 11:30 AM', text: 'Last update'),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  BahamasTextWidget(text: "Attachment", color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.r), border: Border.all(width: 1.w, color: AppColors.greyEC)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.iconImageFile, width: 40.w, height: 40.w),
                        SizedBox(width: 10.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(text: "image_png", color: AppColors.blackBlue, fontSize: 13.sp, fontWeight: FontWeight.w500),
                            BahamasTextWidget(text: "1mb", color: AppColors.blackBlue, fontSize: 13.sp, fontWeight: FontWeight.w500),
                          ],
                        ),
                        Spacer(),
                        GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.policyDetailsScreen);
                            },
                            child: Image.asset(AppAssets.iconEye, width: 24.w, height: 24.w)),
                        SizedBox(width: 10.w),
                        Image.asset(AppAssets.iconFileDownload, width: 24.w, height: 24.w),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      ClipRRect(borderRadius: BorderRadius.circular(35.r), child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                      SizedBox(width: 10.w),
                      BahamasTextWidget(text: "Sarah Thompson", color: AppColors.blackBlue, fontSize: 12.sp, fontWeight: FontWeight.w600),
                      Spacer(),
                      BahamasTextWidget(text: "(Transport Department)", color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ManageDateAndText extends StatelessWidget {
  final String date;
  final String text;
  const ManageDateAndText({
    super.key,
    required this.date,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          color: AppColors.primaryLight,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
            SizedBox(width: 5.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(text: date, textAlign: TextAlign.start, color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w600),
                BahamasTextWidget(text: text, textAlign: TextAlign.start, color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
    );
  }
}
