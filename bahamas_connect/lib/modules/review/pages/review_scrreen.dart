import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/event_calender/provider/feedback_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_colors.dart';

class ReviewPage extends StatefulWidget {
  String eventId;
  ReviewPage({super.key, required this.eventId});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {

  TextEditingController feedbackTextController = TextEditingController();
  // Map<int, int?> selectedSingleOption = {};

  // int selectedOption = 0;
  List eventRoleList = ["Excellent", "Good", "Average", "Poor"];
  List eventAspectList = ["Speaker Presentations", "Networking Opportunities", "Venue & arrangements", "Other (Text Box)"];
  List eventRateList = ["Yes", "No"];
  int selectedOption = -1;
  int selectedYesNo = -1;
  // Map<int, Set<int>> selectedOptions = {};
  Map<int, bool> selectedOptions = {};
  final TextEditingController _textController = TextEditingController();

@override
  void initState() {
    // TODO: implement initState
  log("this is selected Event Id ===> ${widget.eventId}");

    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      final feedbackProvider = Provider.of<FeedbackProvider>(context, listen: false);

      await feedbackProvider.getFeedback(widget.eventId);
    },);
  }

  // void saveAnswers(List<String> questions) {
  //   List<Map<String, dynamic>> userAnswers = [];
  //
  //   for (var q in questions) {
  //     Map<String, dynamic> answer = {"question_id": q.id};
  //
  //     if (q.type == "single_choice") {
  //       answer["answer"] = selectedOption >= 0 ? q.options[selectedOption] : "";
  //     } else if (q.type == "multi_choice") {
  //       answer["answer"] = selectedOptions.entries
  //           .where((e) => e.value)
  //           .map((e) => q.options[e.key])
  //           .toList();
  //     } else if (q.type == "text") {
  //       answer["answer"] = _textController.text;
  //     } else if (q.type == "yes_no") {
  //       answer["answer"] = selectedYesNo >= 0 ? ["Yes", "No"][selectedYesNo] : "";
  //     }
  //
  //     userAnswers.add(answer);
  //   }
  //
  //   print("User Answers: $userAnswers");
  // }
  Widget _buildYesNoToggle(List<String> options) {
    int? groupValue = selectedYesNo >= 0 ? selectedYesNo : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Radio<int>(
                fillColor: WidgetStateColor.resolveWith((states) => AppColors.secondary),
                value: index,
                groupValue: groupValue,
                onChanged: (value) {
                  setState(() {
                    selectedYesNo = value!;
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }
  Widget _buildTextInput() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: TextFormField(
        controller: _textController,
        maxLines: 4,
        cursorColor: AppColors.grey,
        style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
        decoration: InputDecoration(
          hintText: "Type your response...",
          hintStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
          contentPadding: EdgeInsets.all(10.r),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSingleChoice(List<String> options) {
    int? groupValue = selectedOption >= 0 ? selectedOption : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        return Row(
          children: [
            SizedBox(
              width: 20.w,
              child: Radio<int>(
                fillColor: MaterialStateColor.resolveWith((states) => AppColors.secondary),
                value: index,
                groupValue: groupValue,
                onChanged: (value) {
                  setState(() {
                    selectedOption = value!;
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildMultiChoice(List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: options.map((option) {
        int index = options.indexOf(option);
        bool isSelected = selectedOptions[index] ?? false;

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
                    selectedOptions[index] = value!;
                  });
                },
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              option,
              style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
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
            final eventDetail = feedbackProvider.completeFeedbackList?.data?.data;
            final event= feedbackProvider.completeFeedbackList;
            log("this is response ==> $eventDetail");
            return feedbackProvider.isLoading ? Center(child: CircularProgressIndicator(),): Padding(
              padding: EdgeInsets.all(16.w),
              child: event?.data==null ? Flexible(child: Center(child: Text("No Review Data Found"),)): Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Container(
                  //   padding: EdgeInsets.all(16.r),
                  //   decoration: BoxDecoration(
                  //     color: AppColors.primaryLight,
                  //     borderRadius: BorderRadius.circular(8.0),
                  //   ),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           Text(
                  //             eventDetail?.event.title ?? "N/a ",
                  //             style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                  //           ),
                  //           Container(
                  //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  //             decoration: BoxDecoration(
                  //               color: AppColors.green,
                  //               borderRadius: BorderRadius.circular(4.0),
                  //             ),
                  //             child: Text(
                  //               'General Event',
                  //               style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12.sp),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //       SizedBox(height: 15.h),
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Text(
                  //             'Date & time',
                  //             style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                  //           ),
                  //           Text(
                  //             "${eventDetail?.event.time} "+changeDateYMD(eventDetail!.event.date),
                  //             style: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                  //           ),
                  //         ],
                  //       ),
                  //       SizedBox(height: 15.h),
                  //       Text(
                  //         'Brief Description',
                  //         style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                  //       ),
                  //       SizedBox(height: 5.h),
                  //       Text(
                  //       eventDetail.event.description ?? "N/a",
                  //         style: GoogleFonts.poppins(fontSize: 12.sp, color: AppColors.grey, fontWeight: FontWeight.normal),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  SizedBox(height: 20.h),
                 Column(
                    children: [
                      Text("${eventDetail?.length.toString()}"),
                      for (var q in eventDetail!)

                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(10.r),
                          margin: EdgeInsets.only(bottom: 20.h),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(8.0),
                            boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [


                              Text(
                                "${eventDetail!.indexOf(q) + 1}. ${q.question}",
                                style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ),
                              SizedBox(height: 8.h),


                              if (q.type == "single_choice")
                                _buildSingleChoice(q.options),
                              if (q.type == "multi_choice")
                                _buildMultiChoice(q.options),
                              if (q.type == "text")
                                _buildTextInput(),
                              if (q.type == "yes_no")
                                _buildYesNoToggle(q.options),

                              SizedBox(height: 8.h),
                            ],
                          ),
                        ),
                    ],
                  ),
                  // Column(children: [
                  //   Container(
                  //     width: double.infinity,
                  //     padding: EdgeInsets.all(10.r),
                  //     decoration: BoxDecoration(
                  //         color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Text(
                  //           "1. How would you rate the event overall? ",
                  //           style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //         ),
                  //         SizedBox(height: 8.h),
                  //         Column(
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: List.generate(4, (index) {
                  //               return Row(
                  //                 children: [
                  //                   SizedBox(
                  //                     width: 20.w,
                  //                     child: Radio<int>(
                  //                       fillColor: WidgetStateProperty.all(AppColors.secondary),
                  //                       overlayColor: WidgetStateProperty.all(AppColors.secondary),
                  //                       value: index,
                  //                       groupValue: selectedOption,
                  //                       onChanged: (value) {
                  //                         setState(() {
                  //                           selectedOption = value!;
                  //                         });
                  //                       },
                  //                     ),
                  //                   ),
                  //                   SizedBox(width: 8.w),
                  //                   Text(
                  //                     eventRoleList[index],
                  //                     style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //                   ),
                  //                 ],
                  //               );
                  //             })),
                  //         SizedBox(height: 8.h),
                  //       ],
                  //     ),
                  //   ),
                  //   SizedBox(height: 20.h),
                  //
                  //   /// Question 2
                  //   Container(
                  //     width: double.infinity,
                  //     padding: EdgeInsets.all(10.r),
                  //     decoration: BoxDecoration(
                  //         color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Text(
                  //           "2. What aspect of the event did you find most valuable?",
                  //           style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //         ),
                  //         SizedBox(height: 8.h),
                  //         Column(
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: List.generate(4, (index) {
                  //               return Row(
                  //                 children: [
                  //                   SizedBox(
                  //                     width: 20.w,
                  //                     child: Checkbox(
                  //                         fillColor: WidgetStateProperty.all(AppColors.secondary), overlayColor: WidgetStateProperty.all(AppColors.secondary), value: true, onChanged: (bool? value) {}),
                  //                   ),
                  //                   SizedBox(width: 8.w),
                  //                   Text(
                  //                     eventRoleList[index],
                  //                     style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //                   ),
                  //                 ],
                  //               );
                  //             })),
                  //         SizedBox(height: 8.h),
                  //       ],
                  //     ),
                  //   ),
                  //   SizedBox(height: 20.h),
                  //
                  //   /// Question 3
                  //   Container(
                  //     width: double.infinity,
                  //     padding: EdgeInsets.all(10.r),
                  //     decoration: BoxDecoration(
                  //         color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Text(
                  //           "3. What improvements would you suggest for future events?",
                  //           style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //         ),
                  //         SizedBox(height: 8.h),
                  //         Container(
                  //           decoration: BoxDecoration(
                  //             border: Border.all(color: AppColors.secondary, width: 1),
                  //             borderRadius: BorderRadius.circular(10.r),
                  //           ),
                  //           child: TextFormField(
                  //             maxLines: 4,
                  //             cursorColor: AppColors.grey,
                  //             style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                  //             decoration: InputDecoration(
                  //                 hintText: "Type your response...",
                  //                 hintStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                  //                 contentPadding: EdgeInsets.all(10.r),
                  //                 border: InputBorder.none),
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  //   SizedBox(height: 20.h),
                  //
                  //   /// Question 4
                  //   Container(
                  //     width: double.infinity,
                  //     padding: EdgeInsets.all(10.r),
                  //     decoration: BoxDecoration(
                  //         color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Text(
                  //           "4. How would you rate the event overall?",
                  //           style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //         ),
                  //         SizedBox(height: 8.h),
                  //         Column(
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: List.generate(2, (index) {
                  //               return Row(
                  //                 children: [
                  //                   SizedBox(
                  //                     width: 20.w,
                  //                     child: Radio<int>(
                  //                       fillColor: WidgetStateProperty.all(AppColors.secondary),
                  //                       overlayColor: WidgetStateProperty.all(AppColors.secondary),
                  //                       value: index,
                  //                       groupValue: selectedOption,
                  //                       onChanged: (value) {
                  //                         setState(() {
                  //                           selectedOption = value!;
                  //                         });
                  //                       },
                  //                     ),
                  //                   ),
                  //                   SizedBox(width: 8.w),
                  //                   Text(
                  //                     eventRateList[index],
                  //                     style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                  //                   ),
                  //                 ],
                  //               );
                  //             })),
                  //         SizedBox(height: 8.h),
                  //       ],
                  //     ),
                  //   ),
                  //   SizedBox(height: 30.h),
                  // ],),
                  /// Question 1


                  /// Button
                  BahamasButton(radius: BorderRadius.circular(100.r), onTap: () {}, buttonText: 'Submit Feedback'),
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
