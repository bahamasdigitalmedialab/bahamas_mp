import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/access_analytics/providers/analytics_provider.dart';
import 'package:bahamas_connect/modules/access_analytics/widgets/custom_line_code.dart';
import 'package:bahamas_connect/modules/access_analytics/widgets/line_chart_double.dart';
import 'package:bahamas_connect/modules/access_analytics/widgets/pie_chart.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_assets.dart';
import '../../core/utils/app_colors.dart';

class AccessAnalyticsScreen extends StatefulWidget {
  const AccessAnalyticsScreen({super.key});

  @override
  State<AccessAnalyticsScreen> createState() => _AccessAnalyticsScreenState();
}

class _AccessAnalyticsScreenState extends State<AccessAnalyticsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    final analyticsProvider =
        Provider.of<AnalyticsProvider>(context, listen: false);
    analyticsProvider.fetchAnalytics();
    analyticsProvider.fetchMetrics();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Analytics Dashboard'),
      body: SingleChildScrollView(
        child: Consumer<AnalyticsProvider>(
          builder: (context, analyticsProvider, child) {
            final data = analyticsProvider.dashboardAnalytics?.data;
            final metrics = analyticsProvider.dashboardMetrics?.data;
            return analyticsProvider.isLoading
                ? SizedBox(
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: Center(child: CircularProgressIndicator()))
                : Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        data?.topMPTeamMember != null
                            ? Column(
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
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(6.r),
                                        border: Border.all(
                                            color: AppColors.blackBlue
                                                .withOpacity(.2),
                                            width: 1.w)),
                                    child: data?.topMPTeamMember == null
                                        ? BahamasTextWidget(
                                            text: "No Data Found")
                                        : Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              35.r),
                                                      child: Container(
                                                        height: 35,
                                                        width: 35,
                                                        color:
                                                            Color(0xffEAF7FB),
                                                        child: Icon(
                                                          Icons.person,
                                                          size: 15,
                                                          color:
                                                              AppColors.primary,
                                                        ),
                                                      )),
                                                  SizedBox(width: 10.w),
                                                  BahamasTextWidget(
                                                      text: "John Deo",
                                                      color: AppColors.black,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w700),
                                                ],
                                              ),
                                              SizedBox(height: 10.h),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      BahamasTextWidget(
                                                          text:
                                                              "Resolved Issue",
                                                          color: AppColors
                                                              .blackBlue,
                                                          fontSize: 14.sp,
                                                          fontWeight:
                                                              FontWeight.w700),
                                                      BahamasTextWidget(
                                                          text: "89",
                                                          color:
                                                              AppColors.black,
                                                          fontSize: 13.sp,
                                                          fontWeight:
                                                              FontWeight.w700),
                                                    ],
                                                  ),
                                                  Container(
                                                    width: 1,
                                                    height: 42.h,
                                                    color: AppColors.secondary
                                                        .withOpacity(.2),
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      BahamasTextWidget(
                                                          text: "Average Time",
                                                          color: AppColors
                                                              .blackBlue,
                                                          fontSize: 14.sp,
                                                          fontWeight:
                                                              FontWeight.w700),
                                                      BahamasTextWidget(
                                                          text:
                                                              "2 Days 3 Hours",
                                                          color:
                                                              AppColors.black,
                                                          fontSize: 13.sp,
                                                          fontWeight:
                                                              FontWeight.w700),
                                                    ],
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                  ),
                                ],
                              )
                            : SizedBox.shrink(),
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
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                  color: AppColors.blackBlue.withOpacity(.2),
                                  width: 1.w)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(
                                  text: "Top Forum Categories & Topics",
                                  color: AppColors.blackBlue,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700),
                              SizedBox(height: 10.h),
                              data?.topForumCategories.isEmpty ?? true
                                  ? Center(
                                      child: BahamasTextWidget(
                                          text: "No Data Found"))
                                  : ListView.builder(
                                      itemCount:
                                          data?.topForumCategories.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        final forum = data?.topForumCategories;
                                        final forumData = forum?[index];
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              margin:
                                                  EdgeInsets.only(bottom: 10),
                                              width: 160.w,
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 4,
                                                    height: 42.h,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.r),
                                                      color: index == 0
                                                          ? Color(0xFFA1D2D6)
                                                          : index == 1
                                                              ? Color(
                                                                  0xFF00778B)
                                                              : Color(
                                                                  0xFFDE781A),
                                                    ),
                                                  ),
                                                  SizedBox(width: 14.w),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        BahamasTextWidget(
                                                            text: forumData
                                                                    ?.forumCategoryName ??
                                                                "N/a",
                                                            color: AppColors
                                                                .blackBlue,
                                                            fontSize: 11.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w700),
                                                        BahamasTextWidget(
                                                            text: forumData
                                                                    ?.forumName ??
                                                                "N/a",
                                                            textAlign:
                                                                TextAlign.start,
                                                            color:
                                                                AppColors.black,
                                                            fontSize: 11.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              // width: 150.w,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  BahamasTextWidget(
                                                      text: "Total Issues",
                                                      color:
                                                          AppColors.blackBlue,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400),
                                                  Row(
                                                    children: [
                                                      BahamasTextWidget(
                                                          text:
                                                              "${forumData?.conversationPercentage}% ",
                                                          color:
                                                              AppColors.black,
                                                          fontSize: 14.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                      BahamasTextWidget(
                                                        text: "Conversations",
                                                        color: AppColors.black,
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        overflow:
                                                            TextOverflow.clip,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(15.w),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                  color: AppColors.blackBlue.withOpacity(.2),
                                  width: 1.w)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(
                                  text: "Top Issue Categories",
                                  color: AppColors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700),
                              SizedBox(height: 10.h),
                              data?.topIssueCategories.isEmpty ?? true
                                  ? Center(
                                      child: BahamasTextWidget(
                                          text: "No Data Found"))
                                  : ListView.builder(
                                      itemCount:
                                          data?.topIssueCategories.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        final issueData =
                                            data?.topIssueCategories[index];
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Image.asset(
                                                    AppAssets.iconHealthcare,
                                                    width: 24.w,
                                                    height: 24.w),
                                                SizedBox(width: 10.w),
                                                BahamasTextWidget(
                                                    text:
                                                        issueData?.categoryName,
                                                    color: AppColors.blackBlue,
                                                    fontSize: 14.sp,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ],
                                            ),
                                            BahamasTextWidget(
                                                text: issueData?.totalRaised
                                                    .toString(),
                                                color: AppColors.blackBlue,
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w700),
                                          ],
                                        );
                                      },
                                    ),

                              // SizedBox(height: 10.h),
                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //   children: [
                              //     Row(
                              //       children: [
                              //         Image.asset(AppAssets.iconEducation, width: 24.w, height: 24.w),
                              //         SizedBox(width: 10.w),
                              //         BahamasTextWidget(text: "Education", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              //       ],
                              //     ),
                              //     BahamasTextWidget(text: "198", color: AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
                              //   ],
                              // ),
                              // SizedBox(height: 10.h),
                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //   children: [
                              //     Row(
                              //       children: [
                              //         Image.asset(AppAssets.iconUtilities, width: 24.w, height: 24.w),
                              //         SizedBox(width: 10.w),
                              //         BahamasTextWidget(text: "Utilities", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              //       ],
                              //     ),
                              //     BahamasTextWidget(text: "173", color: AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
                              //   ],
                              // ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(15.w),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                  color: AppColors.blackBlue.withOpacity(.2),
                                  width: 1.w)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(
                                  text: "Survey Participation Stats",
                                  color: AppColors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700),
                              SizedBox(height: 10.h),
                              Column(
                                children: [
                                  data?.surveyStats == null
                                      ? BahamasTextWidget(text: "No Data Found")
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            BahamasTextWidget(
                                                text: "Total Constituents",
                                                color: AppColors.blackBlue,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600),
                                            Row(
                                              children: [
                                                BahamasTextWidget(
                                                    text: data?.surveyStats
                                                        .totalConstituents
                                                        .toString(),
                                                    color: AppColors.blackBlue,
                                                    fontSize: 14.sp,
                                                    fontWeight:
                                                        FontWeight.w700),
                                                SizedBox(width: 5.w),
                                                Image.asset(
                                                    AppAssets.iconIncrease,
                                                    width: 15.w,
                                                    height: 15.w),
                                                SizedBox(width: 5.w),
                                                BahamasTextWidget(
                                                    text:
                                                        "${data?.surveyStats.growthPercent.toString()}%",
                                                    color: AppColors.greenC55E,
                                                    fontSize: 14.sp,
                                                    fontWeight:
                                                        FontWeight.w700),
                                              ],
                                            ),
                                          ],
                                        ),
                                  Divider(
                                      color: AppColors.greyLight, height: 20.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      BahamasTextWidget(
                                          text: "Total Users Participated",
                                          color: AppColors.blackBlue,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600),
                                      Row(
                                        children: [
                                          BahamasTextWidget(
                                              text: data?.surveyStats
                                                  .totalUsersParticipated
                                                  .toString(),
                                              color: AppColors.blackBlue,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w700),
                                          SizedBox(width: 5.w),
                                          Image.asset(AppAssets.iconIncrease,
                                              width: 15.w, height: 15.w),
                                          SizedBox(width: 5.w),
                                          BahamasTextWidget(
                                              text:
                                                  "${data?.surveyStats.growthPercent.toString()}%",
                                              color: AppColors.greenC55E,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w700),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Divider(
                                      color: AppColors.greyLight, height: 20.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      BahamasTextWidget(
                                          text: "Average Participation Rate",
                                          color: AppColors.blackBlue,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600),
                                      Row(
                                        children: [
                                          BahamasTextWidget(
                                              text:
                                                  "${data?.surveyStats.avgParticipationRate}%",
                                              color: AppColors.blackBlue,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w700),
                                          SizedBox(width: 5.w),
                                          Image.asset(AppAssets.iconIncreaseBg,
                                              width: 24.w, height: 24.w),
                                        ],
                                      ),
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
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6.r),
                                    border: Border.all(
                                        color:
                                            AppColors.blackBlue.withOpacity(.2),
                                        width: 1.w)),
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
                                    metrics!.categoryWiseDistribution.isEmpty
                                        ? Center(
                                            child: BahamasTextWidget(
                                                text: "No Data Found"),
                                          )
                                        : Column(
                                            children: [
                                              PieChartSample2(
                                                length: 1,
                                                percentage: "100%",
                                              ),
                                              SizedBox(height: 15.h),
                                              ListView.builder(
                                                shrinkWrap: true,
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                itemCount: metrics
                                                    .categoryWiseDistribution
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  final categorydata = metrics
                                                          .categoryWiseDistribution[
                                                      index];
                                                  return CategoryWiseDistribution(
                                                      text:
                                                          '${categorydata.title ?? "N/a"} ',
                                                      percent:
                                                          categorydata?.count ==
                                                                  1
                                                              ? 100
                                                              : 50,
                                                      progressColor: AppColors
                                                          .primaryLight);
                                                },
                                              ),
                                            ],
                                          ),
                                    // SizedBox(height: 12.h),
                                    // CategoryWiseDistribution(text: 'Traffic', percent: 60, progressColor: AppColors.primary),
                                    // SizedBox(height: 12.h),
                                    // CategoryWiseDistribution(text: 'Utilities ', percent: 81, progressColor: AppColors.secondary),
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
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(6.r),
                                        border: Border.all(
                                            color: AppColors.blackBlue
                                                .withOpacity(.2),
                                            width: 1.w)),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        BahamasTextWidget(
                                          text: "Total Issues Reported",
                                          fontSize: 14.sp,
                                          textAlign: TextAlign.start,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.blackBlue,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            BahamasTextWidget(
                                                text: metrics
                                                    ?.totalProblemsReported
                                                    .toString(),
                                                color: AppColors.blackBlue,
                                                fontSize: 26.sp,
                                                fontWeight: FontWeight.w700),
                                            Container(
                                              padding: EdgeInsets.all(5.r),
                                              decoration: BoxDecoration(
                                                  color: AppColors.greenC55E
                                                      .withOpacity(.2),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          22.r)),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                      AppAssets.iconIncrease,
                                                      width: 12.w,
                                                      height: 12.h),
                                                  BahamasTextWidget(
                                                      text: "44.2%",
                                                      color:
                                                          AppColors.greenC55E,
                                                      fontSize: 10.sp,
                                                      fontWeight:
                                                          FontWeight.w700)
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
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(6.r),
                                        border: Border.all(
                                            color: AppColors.blackBlue
                                                .withOpacity(.2),
                                            width: 1.w)),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                            Image.asset(AppAssets.iconAvg,
                                                width: 16.w, height: 16.w),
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
                                            child: CustomLineCode(
                                                color: Color(0xFF5BADC8))),
                                        SizedBox(height: 20.h),
                                        Row(
                                          children: [
                                            Image.asset(AppAssets.iconClockAvg,
                                                width: 16.w, height: 16.w),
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
                                            child: CustomLineCode(
                                                color: AppColors.secondary)),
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
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                  color: AppColors.blackBlue.withOpacity(.2),
                                  width: 1.w)),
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
                                child: resolutionRateChart(
                                  [
                                    FlSpot(
                                        0,
                                        metrics.monthlyRaisedVsResolved[0]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        1,
                                        metrics.monthlyRaisedVsResolved[1]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        2,
                                        metrics.monthlyRaisedVsResolved[2]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        3,
                                        metrics.monthlyRaisedVsResolved[3]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        4,
                                        metrics.monthlyRaisedVsResolved[4]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        5,
                                        metrics.monthlyRaisedVsResolved[5]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        6,
                                        metrics.monthlyRaisedVsResolved[6]
                                                .resolved
                                                .toDouble() ??
                                            0),
                                  ],
                                  [
                                    FlSpot(
                                        0,
                                        metrics.monthlyRaisedVsResolved[0]
                                                .raised
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        1,
                                        metrics.monthlyRaisedVsResolved[1]
                                                .raised
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        2,
                                        metrics.monthlyRaisedVsResolved[2]
                                                .raised
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        3,
                                        metrics.monthlyRaisedVsResolved[3]
                                                .raised
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        4,
                                        metrics.monthlyRaisedVsResolved[4]
                                                .raised
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        5,
                                        metrics.monthlyRaisedVsResolved[5]
                                                .raised
                                                .toDouble() ??
                                            0),
                                    FlSpot(
                                        6,
                                        metrics.monthlyRaisedVsResolved[6]
                                                .raised
                                                .toDouble() ??
                                            0),
                                  ],
                                  10,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 12.w,
                                    height: 12.w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.primary),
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
                                    width: 12.w,
                                    height: 12.w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.secondary),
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
                  );
          },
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
            text: TextSpan(
                text: text,
                style: GoogleFonts.montserrat(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black),
                children: [
              TextSpan(
                text: "$percent%",
                style: GoogleFonts.montserrat(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black),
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
