import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PollsAndSurveyListDetails extends StatelessWidget {
  final bool isPoll;
  final String text;
  const PollsAndSurveyListDetails({
    super.key,
    required this.data,
    required this.isPoll,
    required this.text,
  });

  final dynamic data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("$text ${(1).toString().padLeft(2, '0')}", style: GoogleFonts.poppins(color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700)),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.r), color: AppColors.green),
              child: Center(
                child: Text("You haven’t voted on this Poll", style: GoogleFonts.poppins(color: AppColors.white, fontSize: 10.sp, fontWeight: FontWeight.w600)),
              ),
            )
          ],
        ),
        SizedBox(height: 10.sp),
        Container(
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
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 29.w, vertical: 4.h),
                    decoration: BoxDecoration(
                        border: Border.all(color: data == "Inactive" ? AppColors.secondary : AppColors.green, width: 1.w),
                        color: data == "Inactive" ? AppColors.secondary.withOpacity(.1) : AppColors.green.withOpacity(.1),
                        borderRadius: BorderRadius.circular(28.r)),
                    child: Center(
                      child: BahamasTextWidget(text: data, color: AppColors.black, fontSize: 12.sp, fontWeight: FontWeight.w700),
                    ),
                  ),
                  Spacer(),
                  BahamasTextWidget(text: "Total 140 Votes", color: AppColors.blackBlue, fontSize: 10.sp, fontWeight: FontWeight.w700),
                  SizedBox(width: 10.w),
                  PopupMenuButton(
                      color: AppColors.white,
                      offset: Offset(0, 40),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      onSelected: (value) {
                        if (value == 0) {
                          Navigator.pushNamed(context, isPoll ? AppRoutes.addNewPollScreen : AppRoutes.editSurveysScreen);
                        } else if (value == 1) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                contentPadding: EdgeInsets.only(top: 10.h, left: 20.w, right: 20.w),
                                backgroundColor: AppColors.white,
                                content: SizedBox(
                                  height: 250.h,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(height: 30.h, width: 30.w),
                                          Image.asset(AppAssets.iconDeactiveate, height: 100.w, width: 100.w),
                                          InkWell(
                                              onTap: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                        ],
                                      ),
                                      SizedBox(height: 10.h),
                                      BahamasTextWidget(
                                        text: "Are you sure?",
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackBlue,
                                      ),
                                      BahamasTextWidget(
                                        text: "Do you want to deactivate this poll",
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.grey,
                                      ),
                                      SizedBox(height: 15.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 45.w),
                                        child: BahamasButton(
                                          height: 40.h,
                                          textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                          radius: BorderRadius.circular(50.r),
                                          onTap: () {},
                                          buttonText: 'Yes, Confirm',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        } else if (value == 2) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                                backgroundColor: AppColors.white,
                                content: SizedBox(
                                  height: 250.h,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(height: 30.h, width: 30.w),
                                          Image.asset(AppAssets.iconDeleteCircle, height: 100.w, width: 100.w),
                                          InkWell(
                                              onTap: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                        ],
                                      ),
                                      SizedBox(height: 10.h),
                                      BahamasTextWidget(
                                        text: "Are you sure?",
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackBlue,
                                      ),
                                      BahamasTextWidget(
                                        text: "Are you sure you want to Delete this ?",
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.grey,
                                      ),
                                      SizedBox(height: 15.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 45.w),
                                        child: BahamasButton(
                                          height: 40.h,
                                          textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                          radius: BorderRadius.circular(50.r),
                                          onTap: () {},
                                          buttonText: 'Yes, Confirm',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }
                      },
                      itemBuilder: (context) => [
                            PopupMenuItem(
                              height: 44.h,
                              value: 0,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(AppAssets.iconEditBg, height: 30.w, width: 30.w),
                                      SizedBox(width: 8.w),
                                      BahamasTextWidget(
                                        text: "Edit   ",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black0303,
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  Container(
                                    height: 1.h,
                                    width: double.infinity,
                                    color: AppColors.lightDivider,
                                  )
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              height: 44.h,
                              value: 1,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(AppAssets.iconUnreadAll, height: 30.w, width: 30.w),
                                      SizedBox(width: 8.w),
                                      BahamasTextWidget(
                                        text: "Activate",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black0303,
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  Container(
                                    height: 1.h,
                                    width: double.infinity,
                                    color: AppColors.lightDivider,
                                  )
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              height: 36.h,
                              value: 2,
                              child: Row(
                                children: [
                                  Image.asset(AppAssets.iconDelectRed, height: 30.w, width: 30.w),
                                  SizedBox(width: 8.w),
                                  BahamasTextWidget(
                                    text: "Delete",
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.black0303,
                                  )
                                ],
                              ),
                            ),
                          ],
                      child: Image.asset(AppAssets.iconPopUpMenu, width: 20.w, height: 20.h))
                ],
              ),
              SizedBox(height: 8.h),
              BahamasTextWidget(
                  text: "How satisfied are you with the current public transportation system ?", textAlign: TextAlign.start, color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w500),
              SizedBox(height: 8.h),
              Stack(
                children: [
                  Container(
                    height: 40.h,
                    width: MediaQuery.of(context).size.width - 32.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  Container(
                    height: 40.h,
                    width: (MediaQuery.of(context).size.width - 32.w) * .6,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text("2 Hours 17 Mins", style: GoogleFonts.poppins(color: AppColors.white, fontSize: 12.sp, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
