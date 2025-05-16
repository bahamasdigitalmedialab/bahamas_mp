import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateSurveyScreen extends StatefulWidget {
  const CreateSurveyScreen({super.key});

  @override
  State<CreateSurveyScreen> createState() => _CreateSurveyScreenState();
}

class _CreateSurveyScreenState extends State<CreateSurveyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        title: " Surveys",
        actions: Padding(
          padding:  EdgeInsets.only(right: 16.w),
          child: Text("01/05",style: GoogleFonts.poppins(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.grey
          )),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(left: 16.w,right: 16.w,bottom: 50.h),
        child: BahamasButton(
            radius: BorderRadius.circular(100.r),
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.surveyDownloadScreen);
            },
            buttonText: 'Next'),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.arrow_back_ios_new_rounded,size: 21,color: AppColors.black),
                SizedBox(width: 10.w),
                Stack(
                  children: [
                    Container(
                      height: 12.h,
                      width: 300.w,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary.withOpacity(.2)),
                    ),
                    Container(
                      height: 12.h,
                      width: (300.w/5)*3,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.h),
            ListView.separated(
              itemCount: 1,
             // physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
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
                          Text('How satisfied are you with the current public transportation system ?', style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
                          SizedBox(height: 20.h),
                          Consumer<PollsProvider>(
                            builder: (BuildContext context, controller, Widget? child) {
                              return ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: 4,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      controller.updateOptionIndex(index);
                                    },
                                    child: Container(
                                        margin: EdgeInsets.only(bottom: index != 3 ? 15.h : 0),
                                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                                        height: 40.h,
                                        width: double.infinity,
                                        decoration: BoxDecoration(color: controller.optionIndex == index ? AppColors.primary : AppColors.primaryLight, borderRadius: BorderRadius.circular(10.r)),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: BahamasTextWidget(
                                              text: 'Option ${index + 1}', color: controller.optionIndex == index ? AppColors.white : AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                                        )),
                                  );
                                },
                              );
                            },
                          )
                        ],
                      ),
                    )
                  ],
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 20.h),
            ),
          ],
        ),
      ),
    );
  }
}
