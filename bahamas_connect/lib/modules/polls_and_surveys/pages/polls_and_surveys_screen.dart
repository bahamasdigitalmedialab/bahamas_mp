import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/pages/polls_screen.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'Surveys_screen.dart';


class PollsAndSurveysScreen extends StatefulWidget {
  const PollsAndSurveysScreen({super.key});

  @override
  State<PollsAndSurveysScreen> createState() => _PollsAndSurveysScreenState();
}

class _PollsAndSurveysScreenState extends State<PollsAndSurveysScreen> with TickerProviderStateMixin {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pollsSurveys = Provider.of<PollsAndSurveysProvider>(context ,listen: false);
      pollsSurveys.fetchPolls();
      pollsSurveys.fetchSurveys();
      pollsSurveys.updateQueType('All');
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 2, vsync: this);
    return Scaffold(
      appBar: CommonAppbar(
          title: "Polls & Surveys",
          actions: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      contentPadding: EdgeInsets.symmetric(horizontal: 15..w,vertical: 30.h),
                      backgroundColor: AppColors.white,
                      content: SizedBox(
                        height: 130.h,
                        child: Consumer<PollsAndSurveysProvider>(
                          builder: (BuildContext context, controller, Widget? child) {
                            return Column(
                              children: [
                                InkWell(
                                  onTap: (){
                                    controller.updateQueType('Single');
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    height: 55.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10.r),
                                        color: controller.isSingleQue == "Single" ?  AppColors.primary : AppColors.white,
                                        border: Border.all(color: AppColors.greyD0D0)),
                                    child: Center(
                                      child: BahamasTextWidget(text: "Single Question", fontSize: 15.sp,
                                          fontWeight: FontWeight.w700, color: controller.isSingleQue == "Single" ?  AppColors.white : AppColors.blackBlue),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20.h),
                                InkWell(
                                  onTap: (){
                                    controller.updateQueType("Multi");
                                    Navigator.pop(context);

                                  },
                                  child: Container(
                                    height: 55.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10.r),
                                        color: controller.isSingleQue == "Multi" ?  AppColors.primary : AppColors.white, border: Border.all(color: AppColors.greyD0D0)),
                                    child: Center(
                                      child: BahamasTextWidget(text: "Multi Question", fontSize: 15.sp, fontWeight: FontWeight.w700,color: controller.isSingleQue  == "Multi" ?  AppColors.white : AppColors.blackBlue),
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
              child: Image.asset(
                AppAssets.iconManageFilter,
                width: 48.w,
                height: 48.w,
              ),
            ),
          )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.addNewPollScreen);
                },
                child: Container(
                  height: 40.h,
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(50.r)),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.iconPolls, height: 20.w, width: 20.w),
                        SizedBox(width: 5.w),
                        BahamasTextWidget(text: 'Create Poll', fontSize: 15.sp, fontWeight: FontWeight.w600,
                            color: AppColors.white)
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.addNewSurveyScreen);
                },
                child: Container(
                  height: 40.h,
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(50.r)),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.iconSurvey, height: 20.w, width: 20.w),
                        SizedBox(width: 5.w),
                        BahamasTextWidget(text: 'Create Survey', fontSize: 15.sp, fontWeight: FontWeight.w600, color: AppColors.white)
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Consumer<PollsAndSurveysProvider>(builder: (context, value, _) {
        return Column(
          children: [
            TabBar(
                controller: tabController,
                indicatorColor: AppColors.secondary,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w700, color: AppColors.blackBlue),
                unselectedLabelStyle: GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                tabs: [
                  Tab(child: Text("Polls")),
                  Tab(child: Text("Surveys")),
                ]),
            Expanded(
              child: TabBarView(controller: tabController, children: [
                PollsScreen(),
                SurveysScreen(),
              ]),
            )
          ],
        );
      },

      ),
    );
  }
}
