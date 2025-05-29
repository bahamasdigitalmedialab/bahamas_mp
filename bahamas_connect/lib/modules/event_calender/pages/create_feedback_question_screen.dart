import 'package:bahamas_connect/modules/event_calender/pages/question_preview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_button.dart';
import 'package:flutter/material.dart';
import '../../../components/bahamas_dropdown.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/bahamas_text_widget.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/utils.dart';
import '../models/feedbackCreate_model.dart';
import '../provider/feedback_provider.dart';

class CreateFeedbackScreen extends StatefulWidget {
  @override
  State<CreateFeedbackScreen> createState() => _CreateFeedbackScreenState();
}

class _CreateFeedbackScreenState extends State<CreateFeedbackScreen> {
  final List<String> _types = ["single_choice", "multi_choice", "text"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Feedback")),
      body: Consumer<FeedbackProvider>(
        builder: (context, feedbackProvider, child) {
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: ListView(
              children: [
                // Question Field
                BahamasTextFormField(
                  isValidator: false,
                  controller: feedbackProvider.questionController,
                  label: "Enter Feedback Question",
                  hintText: "e.g. How was the event?",
                  // validator: null,

                  onChanged: (value) => feedbackProvider.setQuestion(value),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "This field is required";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 15.h),

                // Type Dropdown
                BahamasDropDown(

                  items: _types,
                  hintText: "Select Type",
                  onChanged: (value) {
                     feedbackProvider.setType(value!);
                    // setState(() {
                    //   _selectedType = value!;
                    // });
                  },
                ),

                SizedBox(height: 15.h),

                // Option Input (if not text)
                if (feedbackProvider.currentType != "text")
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BahamasTextWidget(text: "Add Options", fontSize: 14.sp),
                      Row(
                        children: [
                          Expanded(
                            child: BahamasTextFormField(
                              isValidator: false,
                              validator: null,
                              controller: feedbackProvider.optionController,
                              hintText: "Option",
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.add_circle_outline),
                            onPressed: () => feedbackProvider.addOption(),
                          )
                        ],
                      ),
                      Wrap(
                        spacing: 8,
                        children: feedbackProvider.currentOptions
                            .asMap()
                            .map((i, option) => MapEntry(i, Chip(
                          label: Text(option),
                          // _removeOption(i)
                          onDeleted: () => feedbackProvider.removeOption(i),
                        )))
                            .values
                            .toList(),
                      ),
                    ],
                  ),

                SizedBox(height: 30.h),

                // Save Current Question
                BahamasButton(

                  buttonText: "Add Another Question",
                  textStyle: GoogleFonts.montserrat(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                  ),
                  radius: BorderRadius.circular(100.r),
                  onTap: () => feedbackProvider.addQuestionToList(),
                ),

                SizedBox(height: 15.h),

                // Save All Questions
                feedbackProvider.isLoading? Center(child: CircularProgressIndicator(),) :  BahamasButton(

                  buttonText: "Save All Questions",
                  textStyle: GoogleFonts.montserrat(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                  ),
                  radius: BorderRadius.circular(100.r),
                  onTap: () => feedbackProvider.createFeedback(context),
                ),
                ListView.builder(shrinkWrap: true,
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: feedbackProvider.questions.length,
                  itemBuilder: (context, index) {
                    final q = feedbackProvider.questions[index];

                    return Card(
                      elevation: 0,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Q${index + 1}: ${q.question}", style: TextStyle(fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Text("Type: ${q.type == "single_choice"
                                ? "Single Choice"
                                : q.type == "multi_choice"
                                ? "Multi-Choice"
                                : "Text Input"}"),
                            if (q.type != "text")
                              Wrap(
                                spacing: 8,
                                children: q.options.map((opt) => Chip(label: Text(opt))).toList(),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },

      ),

    );
  }
}