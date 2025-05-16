import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/access_analytics/widgets/custom_line_code.dart';
import 'package:bahamas_connect/modules/access_analytics/widgets/line_chart_double.dart';
import 'package:bahamas_connect/modules/access_analytics/widgets/pie_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

class AccessAnalyticsScreen extends StatefulWidget {
  const AccessAnalyticsScreen({super.key});

  @override
  State<AccessAnalyticsScreen> createState() => _AccessAnalyticsScreenState();
}

class _AccessAnalyticsScreenState extends State<AccessAnalyticsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Analytics Dashboard'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BahamasTextWidget(
                text: "Top Performing Team Member",
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
              SizedBox(height: 10.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(borderRadius: BorderRadius.circular(35.r), child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                        SizedBox(width: 10.w),
                        BahamasTextWidget(text: "John Deo", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w700),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(text: "Resolved Issue", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                            BahamasTextWidget(text: "89", color: AppColors.black, fontSize: 13.sp, fontWeight: FontWeight.w700),
                          ],
                        ),
                        Container(
                          width: 1,
                          height: 42.h,
                          color: AppColors.secondary.withOpacity(.2),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(text: "Average Time", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                            BahamasTextWidget(text: "2 Days 3 Hours", color: AppColors.black, fontSize: 13.sp, fontWeight: FontWeight.w700),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(
                text: "Constituent Insights",
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
              SizedBox(height: 10.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(text: "Top Forum Categories & Topics", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 160.w,
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 42.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.r),
                                  color: AppColors.primaryLight,
                                ),
                              ),
                              SizedBox(width: 14.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    BahamasTextWidget(text: "Infrastructure", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                                    BahamasTextWidget(text: "Road Maintenance", textAlign: TextAlign.start, color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 150.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(text: "Total Issues", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w400),
                              Row(
                                children: [
                                  BahamasTextWidget(text: "58% ", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w600),
                                  BahamasTextWidget(text: "Conversations", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 160.w,
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 42.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.r),
                                  color: AppColors.primary,
                                ),
                              ),
                              SizedBox(width: 14.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    BahamasTextWidget(text: "Environment", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                                    BahamasTextWidget(text: "Plastic Waste Reduction", textAlign: TextAlign.start, color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 150.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(text: "Total Issues", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w400),
                              Row(
                                children: [
                                  BahamasTextWidget(text: "35%  ", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w600),
                                  BahamasTextWidget(text: "Issues Raised", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 160.w,
                          child: Row(
                            children: [
                              Container(
                                width: 4,
                                height: 42.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4.r),
                                  color: AppColors.secondary,
                                ),
                              ),
                              SizedBox(width: 14.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    BahamasTextWidget(text: "Public Safety", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                                    BahamasTextWidget(text: "Local Crime Rates", textAlign: TextAlign.start, color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 150.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(text: "Total Issues", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w400),
                              Row(
                                children: [
                                  BahamasTextWidget(text: "54% ", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w600),
                                  BahamasTextWidget(text: "Surveys", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w400),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(text: "Top Issue Categories", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w700),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(AppAssets.iconHealthcare, width: 24.w, height: 24.w),
                            SizedBox(width: 10.w),
                            BahamasTextWidget(text: "Healthcare", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                          ],
                        ),
                        BahamasTextWidget(text: "245", color: AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(AppAssets.iconEducation, width: 24.w, height: 24.w),
                            SizedBox(width: 10.w),
                            BahamasTextWidget(text: "Education", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                          ],
                        ),
                        BahamasTextWidget(text: "198", color: AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(AppAssets.iconUtilities, width: 24.w, height: 24.w),
                            SizedBox(width: 10.w),
                            BahamasTextWidget(text: "Utilities", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                          ],
                        ),
                        BahamasTextWidget(text: "173", color: AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(text: "Survey Participation Stats", color: AppColors.black, fontSize: 14.sp, fontWeight: FontWeight.w700),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Total Constituents", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                        Row(
                          children: [
                            BahamasTextWidget(text: "4,818", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                            SizedBox(width: 5.w),
                            Image.asset(AppAssets.iconIncrease, width: 15.w, height: 15.w),
                            SizedBox(width: 5.w),
                            BahamasTextWidget(text: "43.2%", color: AppColors.greenC55E, fontSize: 14.sp, fontWeight: FontWeight.w700),
                          ],
                        ),
                      ],
                    ),
                    Divider(color: AppColors.greyLight, height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Total Users Participated", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                        Row(
                          children: [
                            BahamasTextWidget(text: "12,158,187", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                            SizedBox(width: 5.w),
                            Image.asset(AppAssets.iconIncrease, width: 15.w, height: 15.w),
                            SizedBox(width: 5.w),
                            BahamasTextWidget(text: "8%", color: AppColors.greenC55E, fontSize: 14.sp, fontWeight: FontWeight.w700),
                          ],
                        ),
                      ],
                    ),
                    Divider(color: AppColors.greyLight, height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Average Participation Rate", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                        Row(
                          children: [
                            BahamasTextWidget(text: "54%", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w700),
                            SizedBox(width: 5.w),
                            Image.asset(AppAssets.iconIncreaseBg, width: 24.w, height: 24.w),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(
                text: "Performance Metrics",
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      height: 350,
                      padding: EdgeInsets.all(15.w),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BahamasTextWidget(
                            text: "Category -",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.blackBlue,
                          ),
                          BahamasTextWidget(
                            text: "Wise Distribution",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackBlue,
                          ),
                          SizedBox(height: 10.h),
                          PieChartSample2(),
                          SizedBox(height: 12.h),
                          CategoryWiseDistribution(text: 'Network ', percent: 71, progressColor: AppColors.primaryLight),
                          SizedBox(height: 12.h),
                          CategoryWiseDistribution(text: 'Traffic', percent: 60, progressColor: AppColors.primary),
                          SizedBox(height: 12.h),
                          CategoryWiseDistribution(text: 'Utilities ', percent: 81, progressColor: AppColors.secondary),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Container(
                          height: 120.h,
                          width: double.infinity,
                          padding: EdgeInsets.all(15.w),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BahamasTextWidget(
                                text: "Total Issues Reported",
                                fontSize: 14.sp,
                                textAlign: TextAlign.start,
                                fontWeight: FontWeight.w700,
                                color: AppColors.blackBlue,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  BahamasTextWidget(text: "728", color: AppColors.blackBlue, fontSize: 26.sp, fontWeight: FontWeight.w700),
                                  Container(
                                    padding: EdgeInsets.all(5.r),
                                    decoration: BoxDecoration(color: AppColors.greenC55E.withOpacity(.2), borderRadius: BorderRadius.circular(22.r)),
                                    child: Row(
                                      children: [
                                        Image.asset(AppAssets.iconIncrease, width: 12.w, height: 12.h),
                                        BahamasTextWidget(text: "44.2%", color: AppColors.greenC55E, fontSize: 10.sp, fontWeight: FontWeight.w700)
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          height: 220.h,
                          width: double.infinity,
                          padding: EdgeInsets.all(15.w),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(
                                text: "Time Analysis",
                                fontSize: 14.sp,
                                textAlign: TextAlign.start,
                                fontWeight: FontWeight.w700,
                                color: AppColors.blackBlue,
                              ),
                              SizedBox(height: 5.h),
                              Row(
                                children: [
                                  Image.asset(AppAssets.iconAvg, width: 16.w, height: 16.w),
                                  SizedBox(width: 5.w),
                                  BahamasTextWidget(
                                    text: "Avg. Time To Close",
                                    fontSize: 9.sp,
                                    overflow: TextOverflow.ellipsis,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackBlue,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5.h),
                              SizedBox(
                                  height: 45.h,
                                  width: 120.w,
                                  child: CustomLineCode(color: AppColors.primary)),
                              SizedBox(height: 20.h),
                              Row(
                                children: [
                                  Image.asset(AppAssets.iconClockAvg, width: 16.w, height: 16.w),
                                  SizedBox(width: 5.w),
                                  BahamasTextWidget(
                                    text: "Longest Time",
                                    fontSize: 9.sp,
                                    overflow: TextOverflow.ellipsis,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackBlue,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5.h),
                              SizedBox(
                                  height: 45.h,
                                  width: 120.w,
                                  child: CustomLineCode(color: AppColors.secondary)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 20.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r), border: Border.all(color: AppColors.blackBlue.withOpacity(.2), width: 1.w)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(
                      text: "Resolution Rate",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.blackBlue,
                    ),
                    SizedBox(height: 20.h),
                    AspectRatio(
                      aspectRatio: 1.8,
                      child: resolutionRateChart(),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 12.w,height: 12.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary
                          ),
                        ),
                        SizedBox(width: 3.w),
                        BahamasTextWidget(
                          text: "Resolved",
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black,
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          width: 12.w,height: 12.w,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.secondary
                          ),
                        ),
                        SizedBox(width: 3.w),
                        BahamasTextWidget(
                          text: "Raised",
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 50.h)
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryWiseDistribution extends StatelessWidget {
  final String text;
  final int percent;
  final Color progressColor;
  const CategoryWiseDistribution({
    super.key,
    required this.text,
    required this.percent,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
            text: TextSpan(text: text, style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.black), children: [
          TextSpan(
            text: "$percent%",
            style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.black),
          )
        ])),
        SizedBox(height: 8.h),
        CommonPercentIndicator(percent: percent, progressColor: progressColor),
      ],
    );
  }
}

class CommonPercentIndicator extends StatelessWidget {
  final double width;
  final int percent;
  final int? totalPercent;
  final Color progressColor;
  final Color? backgroundColor;

  const CommonPercentIndicator({
    super.key,
    this.width = 155,
    required this.percent,
    this.totalPercent = 100,
    required this.progressColor,
    this.backgroundColor = AppColors.whiteE3E3,
  });

  @override
  Widget build(BuildContext context) {
    return LinearPercentIndicator(
      width: width.w,
      percent: percent / totalPercent!,
      padding: EdgeInsets.zero,
      animation: true,
      animationDuration: 1500,
      alignment: MainAxisAlignment.start,
      progressColor: progressColor,
      backgroundColor: backgroundColor,
    );
  }
}
