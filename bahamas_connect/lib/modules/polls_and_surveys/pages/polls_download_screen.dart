import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../models/poll_average_model.dart';

class PollsDownloadScreen extends StatefulWidget {
  final String pollSurveyId;
  const PollsDownloadScreen({super.key, required this.pollSurveyId});

  @override
  State<PollsDownloadScreen> createState() => _PollsDownloadScreenState();
}

class _PollsDownloadScreenState extends State<PollsDownloadScreen> {
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pollsAndSurveysProvider = Provider.of<PollsAndSurveysProvider>(context,listen: false);
pollsAndSurveysProvider.fetchPollResult(widget.pollSurveyId);
    },);
  }
  Widget _buildPollCard(BuildContext context, String questionId, PollQuestionResult question) {
    return ListView.separated(
      itemCount: 1,
      shrinkWrap: true,
      physics:NeverScrollableScrollPhysics() ,
      itemBuilder: (context, index) {

        return Container(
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

              Text(question.questionText ?? "N/a",
                  style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
              SizedBox(height: 20.h),
              ListView.builder(
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemCount: question.options.length ?? 0,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final optionskeys = question.options.keys.toList();
                  final optionKey = optionskeys[index];
                  final percent = question.options[optionKey];
                  return Container(
                    height: 65.h,
                    // todo  3 replace itemCountlenght -1
                    margin: EdgeInsets.only(bottom: index != 2 ? 15.h : 0),
                    width: double.infinity,
                    decoration: BoxDecoration(border: Border.all(color: AppColors.primary, width: 1.w),
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10.r)),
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
                          child:
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BahamasTextWidget(text: '$optionKey ($percent%)', fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.black),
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
                                    width: 280.w*(percent! / 100),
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
      },
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
    );
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Polls'),
      body: SingleChildScrollView(
        child: Consumer<PollsAndSurveysProvider>(
          builder: (context, pollsAndSurveysProvider, child) {
            if (pollsAndSurveysProvider.isLoading) {
              return Center(child: CircularProgressIndicator());
            }

            final data = pollsAndSurveysProvider.pollsResultList?.data;

            if (data == null || data.isEmpty) {
              return Center(child: Text("No results found."));
            }


            return  Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                children: [
                  for (var entry in data.entries)
                    _buildPollCard(context, entry.key, entry.value),
                  // ListView.builder(
                  //   itemCount: data.length,
                  //   shrinkWrap: true,
                  //   physics: NeverScrollableScrollPhysics(),
                  //   itemBuilder: (context, index) {
                  //     final question = data[index];
                  //     // for (var entry in data.entries){
                  //     // return
                  //     //
                  //     // }
                  //     return ListView.separated(
                  //       itemCount: 1,
                  //       shrinkWrap: true,
                  //       itemBuilder: (context, index) {
                  //
                  //         return Container(
                  //           padding: EdgeInsets.all(10.w),
                  //           decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.white, boxShadow: [
                  //             BoxShadow(
                  //               color: AppColors.black.withOpacity(.3),
                  //               offset: Offset(0, 0),
                  //               blurRadius: 6,
                  //             )
                  //           ]),
                  //           child: Column(
                  //             children: [
                  //               Text(question?.type ?? "no data found"),
                  //               Text(question?.questionText ?? "N/a",
                  //                   style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
                  //               SizedBox(height: 20.h),
                  //               ListView.builder(
                  //                 padding: EdgeInsets.zero,
                  //                 physics: NeverScrollableScrollPhysics(),
                  //                 itemCount: question?.options.length ?? 0,
                  //                 shrinkWrap: true,
                  //                 itemBuilder: (context, index) {
                  //                   final optionskeys = question?.options.keys.toList();
                  //                   final optionKey = optionskeys?[index];
                  //                   final percent = question?.options[optionKey];
                  //                   return Container(
                  //                     height: 65.h,
                  //                     // todo  3 replace itemCountlenght -1
                  //                     margin: EdgeInsets.only(bottom: index != 2 ? 15.h : 0),
                  //                     width: double.infinity,
                  //                     decoration: BoxDecoration(border: Border.all(color: AppColors.primary, width: 1.w),
                  //                         color: AppColors.white,
                  //                         borderRadius: BorderRadius.circular(10.r)),
                  //                     child: Row(
                  //                       children: [
                  //                         Container(
                  //                           width: 10.w,
                  //                           height: 65.h,
                  //                           decoration: BoxDecoration(
                  //                               color: AppColors.primary,
                  //                               borderRadius: BorderRadius.only(
                  //                                 topLeft: Radius.circular(10.r),
                  //                                 bottomLeft: Radius.circular(10.r),
                  //                               )),
                  //                         ),
                  //                         SizedBox(width: 10.w),
                  //                         Padding(
                  //                           padding: EdgeInsets.only(right: 20.w, bottom: 10.h, top: 10.h),
                  //                           child:
                  //                           Column(
                  //                             crossAxisAlignment: CrossAxisAlignment.start,
                  //                             children: [
                  //                               BahamasTextWidget(text: '$optionKey (46%)', fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.black),
                  //                               SizedBox(height: 6.h),
                  //                               Stack(
                  //                                 children: [
                  //                                   Container(
                  //                                     height: 12.h,
                  //                                     width: 280.w,
                  //                                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary.withOpacity(.2)),
                  //                                   ),
                  //                                   Container(
                  //                                     height: 12.h,
                  //                                     width: 210.w,
                  //                                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary),
                  //                                   ),
                  //                                 ],
                  //                               ),
                  //                             ],
                  //                           ),
                  //                         ),
                  //                       ],
                  //                     ),
                  //                   );
                  //                 },
                  //               )
                  //             ],
                  //           ),
                  //         );
                  //       },
                  //       separatorBuilder: (context, index) => SizedBox(height: 20.h),
                  //     );
                  //
                  //   },),

                  SizedBox(height: 20.h),
                  InkWell(
                    onTap: () {
                      log("tap");
                      pollsAndSurveysProvider.generateSurveyExcelFromApi(widget.pollSurveyId);
                    },
                    child: Container(
                      height: 55.h,
                      width: double.infinity,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), border: Border.all(color: AppColors.black, width: 1.w)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(AppAssets.iconFileDownload, width: 24.w, height: 24.w),
                          SizedBox(width: 10.w),
                          BahamasTextWidget(
                            text: 'Download Answer',
                            color: AppColors.blackBlue,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Text("Download the Answer list in Excel format.", style: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue)),
                ],
              ),
            );
          },

        ),
      ),
    );
  }
}
