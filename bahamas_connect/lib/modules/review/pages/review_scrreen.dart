import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/core/utils/app_colors.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/event_calender/provider/feedback_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReviewPage extends StatefulWidget {
  final String eventId;

  const ReviewPage({Key? key, required this.eventId}) : super(key: key);

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  // To store user responses
  // final provider  = Provider.of<FeedbackProvider>(navKey.currentContext!, listen: false);
  final provider = navKey.currentContext!.watch<FeedbackProvider>();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final feedbackProvider =
          Provider.of<FeedbackProvider>(context, listen: false);
      feedbackProvider.userAnswers = {};
      await feedbackProvider.getFeedback(widget.eventId);
    });
  }

  Widget _buildSingleChoice(String questionId, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Radio<int>(
                fillColor: WidgetStateColor.resolveWith(
                    (states) => AppColors.secondary),
                value: index,
                groupValue: provider.selectedIndexes[questionId],
                onChanged: (value) {
                  setState(() {
                    log("this is value ${option}");
                    provider.selectedIndexes[questionId] = value;
                    provider.selectedValues[questionId] = option;
                    // provider.userAnswers[questionId] =value;
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildMultiChoice(String questionId, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        bool isSelected =
            (provider.userAnswers[questionId] as List?)?.contains(index) ??
                false;
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Checkbox(
                checkColor: Colors.white,
                fillColor: WidgetStateProperty.all(AppColors.secondary),
                value: isSelected,
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      if (provider.userAnswers[questionId] == null) {
                        provider.userAnswers[questionId] = <int>[];
                      }
                      (provider.userAnswers[questionId] as List<int>)
                          .add(index);
                    } else {
                      (provider.userAnswers[questionId] as List<int>)
                          .remove(index);
                    }
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildTextInput(String questionId) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: TextFormField(
        maxLines: 4,
        cursorColor: AppColors.grey,
        style: GoogleFonts.montserrat(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.grey),
        decoration: InputDecoration(
          hintText: "Type your response...",
          hintStyle: GoogleFonts.montserrat(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.grey),
          contentPadding: EdgeInsets.all(10.r),
          border: InputBorder.none,
        ),
        onChanged: (value) {
          setState(() {
            provider.userAnswers[questionId] = value;
          });
        },
      ),
    );
  }

  Widget _buildYesNoToggle(String questionId, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        int? selected = provider.userAnswers[questionId];
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Radio<int>(
                fillColor: WidgetStateColor.resolveWith(
                    (states) => AppColors.secondary),
                value: index,
                groupValue: selected,
                onChanged: (value) {
                  setState(() {
                    provider.userAnswers[questionId] = value;
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Review'),
      body: SingleChildScrollView(
        child: Consumer<FeedbackProvider>(
          builder: (context, feedbackProvider, child) {
            final dataList = feedbackProvider.completeFeedbackList?.data?.data1;

            if (feedbackProvider.isLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (dataList == null || dataList.isEmpty) {
              return Center(child: Text("No feedback available."));
            }

            final feedbackEntry = dataList.first;

            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Please answer the following questions:",
                    style: GoogleFonts.montserrat(
                        fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20.h),
                  for (var qna in feedbackEntry.qna ?? [])
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10.r),
                      margin: EdgeInsets.only(bottom: 20.h),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8.0),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.black.withOpacity(.3),
                              offset: Offset(0, 0),
                              blurRadius: 6.r)
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${feedbackEntry.qna!.indexOf(qna) + 1}. ${qna.question}",
                            style: GoogleFonts.montserrat(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackBlue),
                          ),
                          SizedBox(height: 8.h),
                          if (qna.type == "single_choice")
                            _buildSingleChoice(qna.sId!, qna.option ?? []),
                          if (qna.type == "multi_choice")
                            _buildMultiChoice(qna.sId!, qna.option ?? []),
                          if (qna.type == "text") _buildTextInput(qna.sId!),
                          if (qna.type == "yes_no")
                            _buildYesNoToggle(qna.sId!, ["Yes", "No"]),
                        ],
                      ),
                    ),
                  provider.isButtonLoading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : BahamasButton(
                          radius: BorderRadius.circular(100.r),
                          onTap: () {
                            feedbackProvider.submitFeedback(widget.eventId);
                          },
                          // onTap: _submitFeedback,
                          buttonText: 'Submit Feedback',
                        ),
                  SizedBox(height: 30.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
