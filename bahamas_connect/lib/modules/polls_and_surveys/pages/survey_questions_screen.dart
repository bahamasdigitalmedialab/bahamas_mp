import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/utils.dart';
import '../widgets/qna_question_widget.dart';

class SurveyQuestionScreen extends StatefulWidget {
final String pollSurveyId;
   const SurveyQuestionScreen({super.key,required this.pollSurveyId});

  @override
  State<SurveyQuestionScreen> createState() => _SurveyQuestionScreenState();
}

class _SurveyQuestionScreenState extends State<SurveyQuestionScreen> {
  @override
  void initState() {
    // TODO: implement initState
    final pollSurveyProvider = Provider.of<PollsAndSurveysProvider>(context, listen: false);
    pollSurveyProvider.fetchPollSurveyQuestion(widget.pollSurveyId);
    pollSurveyProvider.resetQuestionIndex();
    pollSurveyProvider.singleSelectAnswers.clear();
    pollSurveyProvider.multiSelectAnswers.clear();
    pollSurveyProvider.textAnswers.clear();
    super.initState();


  }
  @override
  Widget build(BuildContext context) {
    int questionIndex = 1;
    return Consumer<PollsAndSurveysProvider>(
    builder: (context, pollsAndSurveysProvider, child) {
      final options = pollsAndSurveysProvider.questionsList?.data;
      final questionLength = options?.data.length;
      return  Scaffold(
        appBar: CommonAppbar(
          title: " Surveys",
          actions: Padding(
            padding:  EdgeInsets.only(right: 16.w),
            child: Text("${pollsAndSurveysProvider.questionIndex}/$questionLength",style: GoogleFonts.poppins(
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
                 pollsAndSurveysProvider.questionIndex ==questionLength
                     ? {if (pollsAndSurveysProvider.allQuestionsAnswered) {
                       pollsAndSurveysProvider.submitQnaResponse(widget.pollSurveyId).then((value) {
                         Navigator.popAndPushNamed(context, AppRoutes.pollsDownloadScreen,arguments: {"pollSurveyId" : widget.pollSurveyId});
                       },)
                 }else {Utils.toastMessage("Answer All Question")}
                 }
                      // Navigator.pushNamed(context, AppRoutes.surveyDownloadScreen)

                     :pollsAndSurveysProvider.incrementQueIndex();


              },
              buttonText: pollsAndSurveysProvider.questionIndex == questionLength ?"Submit": 'Next'  ),
        ),

        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                      onTap: () {
                        pollsAndSurveysProvider.decrementQueIndex();
                      },
                      child: Icon(Icons.arrow_back_ios_new_rounded,size: 21,color: AppColors.black)),
                  SizedBox(width: 10.w),
                  questionLength == null ? SizedBox.shrink() :  Stack(
                    children: [
                      Container(
                        height: 12.h,
                        width: 300.w,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.secondary.withOpacity(.2)),
                      ),
                      Container(
                        height: 12.h,
                        width: (300.w/questionLength!)*(pollsAndSurveysProvider.questionIndex),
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
                  final qna = options?.data[pollsAndSurveysProvider.questionIndex -1];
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
                            Text(options?.data[pollsAndSurveysProvider.questionIndex - 1].text ?? "N/a", style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
                            SizedBox(height: 20.h),
                            if(qna?.type =="SingleChoice")
                  SingleSelectQuestionWidget(qna : qna),
                            if(qna?.type =="MultipleChoice")
                              MutliSelectQuestionWidget(qna: qna),
                            if(qna?.type =="Text")
                              TextQuestionWidget(qna: qna),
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
    },
    );
  }
}
