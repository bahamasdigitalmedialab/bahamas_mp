import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_surveys_provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/manage_policy/provider/policy_provider.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/utils.dart';
import '../models/polls_and_surveys_model.dart';

class EditSurveysScreen extends StatefulWidget {
  // final String pollSurveyId;
  final PollOrSurvey dataModel;
  const EditSurveysScreen({super.key, required this.dataModel});

  @override
  State<EditSurveysScreen> createState() => _AddNewPollScreenState();
}

class _AddNewPollScreenState extends State<EditSurveysScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  @override
  void initState() {
    nameController.text = widget.dataModel.title;
    descriptionController.text = widget.dataModel.description;

    final provider = Provider.of<PollsAndSurveysProvider>(context, listen: false);

    // Set launch and closing dates if available
    if (widget.dataModel.startDate != "" && widget.dataModel.startDate.isNotEmpty) {
      provider.setLaunchDate(widget.dataModel.startDate);
    }

    if (widget.dataModel.endDate != "" && widget.dataModel.endDate.isNotEmpty) {
      provider.setClosingDate(widget.dataModel.endDate);
    }

    // Set show result dropdown
    // && widget.dataModel.show_results.isNotEmpty
    if (widget.dataModel.showResults != null) {
      provider.checkResult(widget.dataModel.showResults);
    }

    // Load existing questions
    if (widget.dataModel.questions != null && widget.dataModel.questions.isNotEmpty) {
      for (var question in widget.dataModel.questions) {
        provider.addQuestion1(question); // Add each question to provider
      }
    }

    super.initState();
  }
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final provider = Provider.of<PollsAndSurveysProvider>(context, listen: false);
  //     if (widget.pollSurveyId != null) {
  //       provider.fetchPollDetails(widget.pollSurveyId!).then((_) {
  //         // After fetching, pre-fill the form fields
  //         _preFillFormFields(provider);
  //       });
  //     }
  //   });
  //   super.initState();
  // }
  @override
  Widget build(BuildContext context) {
    // final provider = context.watch<PollsAndSurveysProvider>();


    return Scaffold(
      appBar: CommonAppbar(title: 'Edit Poll-Survey'),
      body: SingleChildScrollView(
          child: Consumer<PollsAndSurveysProvider>(builder: (context, provider, child) {
            return   Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BahamasTextFormField(
                    controller: provider.pollNameController,
                    isValidator: false,
                    label: "Poll-Survey Name",
                    hintText: "Enter Poll-survey Name",
                    // inputFormatters: [LengthLimitingTextInputFormatter(15)],
                  ),
                  BahamasTextFormField(
                    label: "Small Description",
                    hintText: "Enter small Description",

                    controller: provider.descriptionController,
                    maxLines: 5,
                    inputFormatters: [LengthLimitingTextInputFormatter(250)],
                    onChanged: (val) {
                      context.read<PollsAndSurveysProvider>().descriptionMethodCall();
                    },
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                  ),
                  SizedBox(height: 10.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Consumer<PollsAndSurveysProvider>(
                      builder: (BuildContext context, controller, Widget? child) =>
                          Text("${controller.textCount}/250", style: GoogleFonts.montserrat(fontSize: 13.sp, fontWeight: FontWeight.w500, color: AppColors.grey)),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  BahamasTextWidget(text: "Select Question Type",
                      color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),
                  Consumer<PollsAndSurveysProvider>(
                    builder: (BuildContext context, controller, Widget? child) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              blurRadius: 4,
                              offset: Offset(0, 0),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          child: DropdownButton(
                            hint: Text('Question Types'),
                            isExpanded: true,

                            underline: SizedBox(),
                            value: controller.questionType,
                            icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 27.r),

                            items: controller.questionTypeList.map((area) {

                              return DropdownMenuItem(

                                  value: area,
                                  child: Text(
                                    area.toString(),
                                    style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                                  ));
                            }).toList(),
                            onChanged: (value) {
                              log("this is new value ==> $value");
                              controller.changeQueType((value ?? "").toString());
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20.h),

                  if (provider.questionType != "FreeText")
                    Consumer<PollsAndSurveysProvider>(builder: (context, pollsAndSurveysProvider, child) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              BahamasTextWidget(text: "Add Questions",
                                  color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              InkWell(
                                  onTap: () {
                                    if (provider.questionController.text.trim().isEmpty) {
                                      Utils.toastMessage("Please enter a question");
                                      return;
                                    }

                                    if (provider.questionType != "FreeText" && provider.options.length < 2) {
                                      Utils.toastMessage("Please add at least two options");
                                      return;
                                    }

                                    // provider.questions.clear();

                                    final questionId = DateTime.now().millisecondsSinceEpoch.toString();

                                    final newQuestion = Question(
                                        id: questionId,
                                        text: provider.questionController.text,
                                        type: provider.questionType ?? "SingleChoice",
                                        options: provider.options
                                    );
                                    log("this is new question ==> $newQuestion");
                                    pollsAndSurveysProvider.addQuestion1(newQuestion);

                                    pollsAndSurveysProvider.questionController.clear();
                                    // pollsAndSurveysProvider.clearOptions();
                                    pollsAndSurveysProvider.setQuestionType("SingleChoice");
                                    // provider.addOption(provider.optionController.text.trim());
                                    // provider.optionController.clear();
                                    // provider.questionController.clear();
                                    // provider.clearOptions();
                                    // provider.setQuestionType("SingleChoice");
                                    // context.read<PolicyProvider>().add();
                                  },
                                  child: Image.asset(AppAssets.iconAddPrimaryColor, height: 24.h, width: 24.h)),

                            ],
                          ),
                          SizedBox(height: 10.h),
                          // BahamasButton(onTap: () {
                          //
                          //
                          // }, buttonText: "question"),
                          BahamasTextFormField(
                            controller: provider.questionController,
                            isValidator: false,
                            hintText: "Add question",
                          ),
                          SizedBox(height: 10.h),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BahamasTextWidget(
                                  text: "Add Options", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              InkWell(
                                  onTap: () {
                                    if (provider.optionController.text.trim().isEmpty) {
                                      Utils.greentoastMessage("Please enter a option");
                                      return;
                                    }
                                    provider.addOption(provider.optionController.text.trim());
                                    provider.optionController.clear();

                                    // context.read<PolicyProvider>().add();
                                  },
                                  child: Image.asset(AppAssets.iconAddPrimaryColor, height: 24.h, width: 24.h))
                            ],
                          ),
                          SizedBox(height: 10.h),
                          BahamasTextFormField(
                            isValidator: false,
                            controller: provider.optionController,
                            hintText: "Option",
                          ),
                          // Row(crossAxisAlignment: CrossAxisAlignment.center,
                          //   children: [
                          //     Expanded(
                          //       child: BahamasTextFormField(
                          //         isValidator: false,
                          //         controller: provider.optionController,
                          //         hintText: "Option",
                          //         label: "Add Option",
                          //       ),
                          //     ),
                          //     IconButton(
                          //       icon: Icon(Icons.add_circle_outline, color: AppColors.primary),
                          //       onPressed: () {
                          //         provider.addOption(provider.optionController.text.trim());
                          //         provider.optionController.clear();
                          //       },
                          //     ),
                          //   ],
                          // ),

                          Wrap(
                            spacing: 8,
                            children: provider.options1.asMap().entries.map((entry) {
                              int index = entry.key;
                              String option = entry.value;
                              return Chip(
                                label: Text(option),
                                onDeleted: () => provider.removeOption1(index),
                              );
                            }).toList(),
                          ),
                        ],
                      );
                    },

                    ),
                  if(provider.questionType == "FreeText")
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BahamasTextWidget(text: "Add Questions", color: AppColors.blackBlue,
                                fontSize: 14.sp, fontWeight: FontWeight.w600),
                            InkWell(
                                onTap: () {
                                  if (provider.questionController.text.trim().isEmpty) {
                                    Utils.toastMessage("Please enter a question");
                                    return;
                                  }
                                  //
                                  // if (provider.questionType != "FreeText" && provider.options.length < 2) {
                                  //   Utils.toastMessage("Please add at least two options");
                                  //   return;
                                  // }
                                  // context.read<PolicyProvider>().add();
                                },
                                child: Image.asset(AppAssets.iconAddPrimaryColor, height: 24.h, width: 24.h))
                          ],
                        ),
                        SizedBox(height: 10.h),
                        BahamasTextFormField(
                          controller: provider.questionController,
                          hintText: "Add question",
                        ),
                        SizedBox(height: 10.h),


                      ],
                    ),

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     BahamasTextWidget(text: "Add Questions", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  //     InkWell(
                  //         onTap: () {
                  //           context.read<PolicyProvider>().add();
                  //         },
                  //         child: Image.asset(AppAssets.iconAddPrimaryColor, height: 24.h, width: 24.h))
                  //   ],
                  // ),
                  // SizedBox(height: 10.h),
                  // BahamasTextFormField(
                  //   hintText: "Add question",
                  // ),

                  Consumer<PollsAndSurveysProvider>(
                    builder: (context, provider, _) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: provider.questions1.map((question) {
                          return Container(
                            padding: EdgeInsets.all(10.r),
                            margin: EdgeInsets.only(bottom: 20.h),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 4,
                                  offset: Offset(0, 0),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: Padding(
                              padding: EdgeInsets.all(16.w),
                              child: Column(

                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Align(alignment: Alignment.topRight,
                                    child:InkWell(
                                        onTap: () {
                                          provider.removeQuestion1(question.id);

                                        },
                                        child: Icon(Icons.cancel_outlined)),),
                                  Text(
                                    "Q: ${question.text}",
                                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 10.h),

                                  if (question.type == "FreeText")
                                    TextFormField(
                                      readOnly: true,
                                      maxLines: 4,
                                      decoration: InputDecoration(
                                        hintText: "User will write here...",
                                        border: OutlineInputBorder(),
                                      ),
                                    ),

                                  if (question.type != "FreeText")
                                    Column(

                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("Options:", style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                                        SizedBox(height: 8.h),
                                        Wrap(
                                          spacing: 8,
                                          children: question.options
                                              .map((option) => Chip(label: Text(option)))
                                              .toList(),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: BahamasTextFormField(
                          readOnly: true,
                          label: "Launch Date",
                          hintText:provider.launchDate.isNotEmpty ?provider.launchDate :  "Start" ,
                          ontap: () async {
                            final selectedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2024),
                              lastDate: DateTime(2030),
                            );

                            if (selectedDate != null) {
                              provider.setLaunchDate(changeDateYMD(selectedDate.toString()));
                            }
                          },
                          suffixIcon: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: Image.asset(AppAssets.iconClock, height: 20.h, width: 20.w),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        flex: 1,
                        child: BahamasTextFormField(
                          label: "Closing Date",
                          readOnly: true,
                          hintText:provider.closingDate.isNotEmpty ?provider.closingDate :  "End" ,
                          ontap: () async {
                            final selectedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2024),
                              lastDate: DateTime(2030),
                            );

                            if (selectedDate != null) {
                              provider.setClosingDate(changeDateYMD(selectedDate.toString()));
                            }
                          },
                          suffixIcon: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: Image.asset(AppAssets.iconClock, height: 20.h, width: 20.w),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  BahamasTextWidget(text: "Show Results", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 10.h),
                  Consumer<PollsAndSurveysProvider>(
                    builder: (BuildContext context, controller, Widget? child) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              blurRadius: 4,
                              offset: Offset(0, 0),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          child: DropdownButton(
                            hint: Text('After Each Entry'),
                            isExpanded: true,
                            underline: SizedBox(),
                            value: controller.selectResult,
                            icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 27.r),
                            items: controller.resultList.map((area) {
                              return DropdownMenuItem(
                                  value: area,
                                  child: Text(
                                    area.toString(),
                                    style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                                  ));
                            }).toList(),
                            onChanged: (value) {
                              controller.checkResult((value ?? "").toString());
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),
                  BahamasButton(
                      textStyle: GoogleFonts.montserrat(
                        color: AppColors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                      ),
                      radius: BorderRadius.circular(100.r),
                      onTap: () {
                        provider.editPollSurvey(provider.pollSurveyId).then((value) {
                          Navigator.pop(context);
                          // Navigator.popAndPushNamed(context, AppRoutes.pollsAndSurveysScreen);
                        },);
// provider.valiator() ?Utils.greentoastMessage("Validate") : ("Not Validate");
                      },
                      buttonText: 'Update'),
                  SizedBox(height: 40.h),
                ],
              ),
            );
          },)

      ),
    );
  }
}
