import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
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

class PollsQuestionScreen extends StatefulWidget {
  String pollSurveyId;
  String showResult;
  PollsQuestionScreen({super.key, required this.pollSurveyId, required this.showResult});

  @override
  State<PollsQuestionScreen> createState() => _PollsQuestionScreenState();
}

class _PollsQuestionScreenState extends State<PollsQuestionScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      log("this is poll id ==> ${widget.pollSurveyId}");
      final pollsAndSurveysProvider = Provider.of<PollsAndSurveysProvider>(context,listen: false);
      pollsAndSurveysProvider.fetchPollSurveyQuestion(widget.pollSurveyId);
      pollsAndSurveysProvider.singleSelectAnswers.clear();
      pollsAndSurveysProvider.multiSelectAnswers.clear();
      pollsAndSurveysProvider.textAnswers.clear();
    },);
  }
  @override
  void dispose() {
    super.dispose();
    // final pollsAndSurveysProvider = Provider.of<PollsAndSurveysProvider>(context,listen: false);


  }
  @override
  Widget build(BuildContext context) {
    final pollsAndSurveysProvider = Provider.of<PollsAndSurveysProvider>(context,listen: false);

    return Scaffold(
      appBar: CommonAppbar(title: 'Polls'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: pollsAndSurveysProvider.buttonLoading ?Center(child: CircularProgressIndicator(),):
      Padding(
        padding:  EdgeInsets.only(left: 16.w,right: 16.w,bottom: 30.h),
        child: BahamasButton(
            radius: BorderRadius.circular(100.r),
            onTap: () {
              if (pollsAndSurveysProvider.allQuestionsAnswered) {
                // final responses = pollsAndSurveysProvider.formattedUserAnswers;
                pollsAndSurveysProvider.getGroupedAns();

                // log("User Responses list : $responses");

                // Proceed to submit
                pollsAndSurveysProvider.submitQnaResponse(widget.pollSurveyId).then((success) {

                  // Utils.greentoastMessage("Submitted successfully!");
if(widget.showResult == "After Each Entry"){
                  Navigator.popAndPushNamed(context, AppRoutes.pollsDownloadScreen,arguments: {
                    "pollSurveyId" : widget.pollSurveyId,
                  });}
else {
  Navigator.popAndPushNamed(context, AppRoutes.pollsAndSurveysScreen);
}

                  // Utils.toastMessage("Failed to submit");

                });
              } else {
                Utils.greentoastMessage("Please answer all questions.");
              }

              // pollsAndSurveysProvider.submitQnaResponse(widget.pollSurveyId);
            }, buttonText: 'Continue'),
      ),
      body: SingleChildScrollView(
        child: Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
          final qnaData= pollsAndSurveysProvider.questionsList?.data;
        return pollsAndSurveysProvider.isLoading ? Expanded(child: Center(child: CircularProgressIndicator(),)):Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            children: [
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: qnaData?.data.length ?? 0,
          itemBuilder: (context, index) {
            final qna = qnaData?.data[index];
          return Container(
            padding: EdgeInsets.all(10.w),
            margin: EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.white, boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(.3),
                offset: Offset(0, 0),
                blurRadius: 6,
              )
            ]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(qna?.text ?? "N/a", style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue)),
                SizedBox(height: 20.h),
                if (pollsAndSurveysProvider.validationErrors[qna?.id] != null)
                  Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Text(
                      pollsAndSurveysProvider.validationErrors[qna?.id]!,
                      style: TextStyle(color: Colors.red, fontSize: 12.sp),
                    ),
                  ),
                Consumer<PollsAndSurveysProvider>(
                  builder: (BuildContext context, pollsAndSurveysProvider, Widget? child) {
        
        
                    return qnaData!.data.isEmpty ? Center(
                      child: BahamasTextWidget(text: "No Question Found for this Poll"),):
                    Column(
                      children: [
                        if(qna?.type == "SingleChoice")
                        SingleSelectQuestionWidget(qna: qna),
                        if(qna?.type == "MultipleChoice")
                          MutliSelectQuestionWidget(qna: qna,),
                        if(qna?.type == "Text")
                        TextQuestionWidget(qna: qna)
                          // ListView.builder(
                          //   padding: EdgeInsets.zero,
                          //   itemCount: qna?.options.length,
                          //   shrinkWrap: true,
                          //   physics: NeverScrollableScrollPhysics(),
                          //   itemBuilder: (context, index) {
                          //     final qnaOtions = qna?.options;
                          //     // final qnatype = qnaData.data[0];
                          //     final questionId = qna?.id ?? "mq_$index";
                          //     final isSelected = pollsAndSurveysProvider.multiSelectAnswers.containsKey(questionId) &&
                          //         pollsAndSurveysProvider.multiSelectAnswers[questionId]!.contains(index) ?? false;
                          //     return
                          //
                          //       InkWell(
                          //         onTap: () {
                          //           pollsAndSurveysProvider.updateMultiSelect(questionId, index);
                          //           // pollsAndSurveysProvider.updatemultiIndex(questionId, index);
                          //           // pollsAndSurveysProvider.updateSingleSelect(questionId, index);
                          //           // pollsAndSurveysProvider.updateOptionIndex(index) ;
                          //         },
                          //         child: Container(
                          //             margin: EdgeInsets.only(bottom: index != 3 ? 15.h : 0),
                          //             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                          //             height: 40.h,
                          //             width: double.infinity,
                          //             decoration: BoxDecoration(
                          //                 color: isSelected ? AppColors.primary : AppColors.primaryLight,
                          //                 borderRadius: BorderRadius.circular(10.r)),
                          //             child: Align(
                          //               alignment: Alignment.centerLeft,
                          //               child: BahamasTextWidget(
                          //                   text: qnaOtions?[index],
                          //                   color: isSelected ? AppColors.white : AppColors.blackBlue,
                          //                   fontSize: 14.sp, fontWeight: FontWeight.w700),
                          //             )),
                          //       ) ;
                          //
                          //   },
                          // ),
        
        
        
        
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },)
        
            ],
          ),
        );
        },
        
        ),
      ),
    );
  }
}
