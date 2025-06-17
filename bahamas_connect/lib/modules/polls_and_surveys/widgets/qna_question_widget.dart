import 'dart:developer';

import 'package:bahamas_connect/modules/polls_and_surveys/models/pollsSurveyQuestion_model.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/app_colors.dart';
import '../../../main.dart';
class MutliSelectQuestionWidget extends StatelessWidget {
  PollQuestionModel? qna;
  MutliSelectQuestionWidget({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
      return  ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: qna?.options.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final qnaOtions = qna?.options;
          // final qnatype = qnaData.data[0];
          final questionId = qna?.id ?? "mq_$index";
          final isSelected = pollsAndSurveysProvider.multiSelectAnswers.containsKey(questionId) &&
              (pollsAndSurveysProvider.multiSelectAnswers[questionId]as List).contains(qna?.options[index]);
          return

            InkWell(
              onTap: () {
                // print((pollsAndSurveysProvider.multiSelectAnswers[questionId]as List)[index]);
                print(qna?.options[index]);
                pollsAndSurveysProvider.updateMultiSelect(questionId, qna?.options[index] ?? "");
                pollsAndSurveysProvider.getGroupedAns();

                // pollsAndSurveysProvider.updatemultiIndex(questionId, index);
                // pollsAndSurveysProvider.updateSingleSelect(questionId, index);
                // pollsAndSurveysProvider.updateOptionIndex(index) ;
              },
              child: Container(
                  margin: EdgeInsets.only(bottom: index != 3 ? 15.h : 0),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                  height: 40.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10.r)),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: BahamasTextWidget(
                        text: qnaOtions?[index],
                        color: isSelected ? AppColors.white : AppColors.blackBlue,
                        fontSize: 14.sp, fontWeight: FontWeight.w700),
                  )),
            ) ;

        },
      );
    },

    );
  }
}
class SingleSelectQuestionWidget extends StatelessWidget {
  PollQuestionModel? qna;

  SingleSelectQuestionWidget({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return
    Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
      return ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: qna?.options.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final qnaOtions = qna?.options;
          // final qnatype = qnaData.data[0];
          final questionId = qna?.id ?? "q_$index";
          final isSelected = pollsAndSurveysProvider.singleSelectAnswers.containsKey(questionId)
              &&  pollsAndSurveysProvider.singleSelectAnswers[questionId] == qna?.options[index];
          return

            InkWell(
              onTap: () {
// log(qna!.options[index].toString());
                pollsAndSurveysProvider.updateSingleSelect(questionId, qna?.options[index] ??"");
                // print(pollsAndSurveysProvider.singleSelectAnswers);
                // print(pollsAndSurveysProvider.singleSelectAnswers);
// pollsAndSurveysProvider.getGroupedAns();

                // pollsAndSurveysProvider.updateOptionIndex(index) ;
              },
              child: Container(
                  margin: EdgeInsets.only(bottom: index != 3 ? 15.h : 0),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 11.h),
                  height: 40.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10.r)),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: BahamasTextWidget(
                        text: qnaOtions?[index],
                        color: isSelected ? AppColors.white : AppColors.blackBlue,
                        fontSize: 14.sp, fontWeight: FontWeight.w700),
                  )),
            ) ;

        },
      );
    },

    );

  }
}
class TextQuestionWidget extends StatelessWidget {
  PollQuestionModel? qna;

  TextQuestionWidget({super.key, required this.qna});

  @override
  Widget build(BuildContext context) {
    return
    Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
      return  BahamasTextFormField(
        onChanged:
            (value) {
          pollsAndSurveysProvider.updateTextAnswer(qna!.id, value);
        },
        maxLines: 4,
        hintText: "Type Your Response....",  border: InputBorder.none,
        contentPadding: EdgeInsets.all(10.r),
      );
    },

    );

  }
}

