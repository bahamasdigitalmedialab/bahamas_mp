import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SurveyDownloadScreen extends StatefulWidget {
  const SurveyDownloadScreen({super.key});

  @override
  State<SurveyDownloadScreen> createState() => _SurveyDownloadScreenState();
}

class _SurveyDownloadScreenState extends State<SurveyDownloadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: ' Surveys'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 16.w,right: 16.w,top: 20.h,bottom: 80.h),
          child: Column(
            children: [
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => SizedBox(height: 20),
                itemCount: 2,
                itemBuilder: (context, index) {
                return  Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.white, boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(.3),
                      offset: Offset(0, 0),
                      blurRadius: 6,
                    )
                  ]),
                  child: Column(
                    children: [
                      Text('${index+1}. How satisfied are you with the current public transportation system ?', style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
                      SizedBox(height: 20.h),
                      ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(height: 15.h),
                        padding: EdgeInsets.zero,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 3,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            height: 65.h,
                            width: double.infinity,
                            decoration: BoxDecoration(border: Border.all(color: AppColors.primary, width: 1.w), color: AppColors.white, borderRadius: BorderRadius.circular(10.r)),
                            child: Row(
                              children: [
                                Container(
                                  width: 10.w,
                                  height: 65.h,
                                  decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10.r),
                                        bottomLeft: Radius.circular(10.r),
                                      )),
                                ),
                                SizedBox(width: 10.w),
                                Padding(
                                  padding: EdgeInsets.only(right: 20.w, bottom: 10.h, top: 10.h),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      BahamasTextWidget(text: 'Option 1 (46%)', fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.black),
                                      SizedBox(height: 6.h),
                                      Stack(
                                        children: [
                                          Container(
                                            height: 12.h,
                                            width: 280.w,
                                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary.withOpacity(.2)),
                                          ),
                                          Container(
                                            height: 12.h,
                                            width: 210.w,
                                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                    ],
                  ),
                );
              },),
              SizedBox(height: 20.h),
              InkWell(
                onTap: (){},
                child: Container(
                  height: 55.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.black,
                      width: 1.w
                    )
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppAssets.iconFileDownload,width: 24.w,height: 24.w),
                      SizedBox(
                        width: 10.w
                      ),
                      BahamasTextWidget(text: 'Download Answer',color: AppColors.blackBlue,
                      fontSize: 16.sp,fontWeight: FontWeight.w700,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              Text("Download the Answer list in Excel format.",style: GoogleFonts.poppins(
                fontSize: 12.sp,fontWeight: FontWeight.w500,color: AppColors.blackBlue
              )),
            ],
          ),
        ),
      ),
    );
  }
}
