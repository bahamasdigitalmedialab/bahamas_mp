import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/manage_policy/provider/policy_provider.dart';
import 'package:bahamas_connect/modules/polls_and_surveys/provider/polls_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditSurveysScreen extends StatelessWidget {
  const EditSurveysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Edit surveys'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BahamasTextFormField(
                label: "Poll Name",
                hintText: "Enter poll Name",
                // inputFormatters: [LengthLimitingTextInputFormatter(15)],
              ),
              BahamasTextFormField(
                label: "Small Description",
                hintText: "Enter small Description",
                maxLines: 5,
                inputFormatters: [LengthLimitingTextInputFormatter(250)],
                onChanged: (val) {
                  context.read<PollsProvider>().descriptionMethodCall();
                },
                controller: context.read<PollsProvider>().descriptionController,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              ),
              SizedBox(height: 10.h),
              Align(
                alignment: Alignment.centerRight,
                child: Consumer<PollsProvider>(
                  builder: (BuildContext context, controller, Widget? child) =>
                      Text("${controller.textCount}/250", style: GoogleFonts.montserrat(fontSize: 13.sp, fontWeight: FontWeight.w500, color: AppColors.grey)),
                ),
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(text: "Select Question Type", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
              SizedBox(height: 10.h),
              Consumer<PollsProvider>(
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
                        hint: Text('Radio'),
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
                          controller.changeQueType((value ?? "").toString());
                        },
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BahamasTextWidget(text: "Add Questions", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                  InkWell(
                      onTap: () {
                        context.read<PolicyProvider>().add();
                      },
                      child: Image.asset(AppAssets.iconAddPrimaryColor, height: 24.h, width: 24.h))
                ],
              ),
              SizedBox(height: 10.h),
              BahamasTextFormField(
                hintText: "Add question",
              ),
              Consumer<PolicyProvider>(
                builder: (BuildContext context, controller, Widget? child) {
                  return ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.count,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            SizedBox(height: 20.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                BahamasTextWidget(text: "Add Questions ${(index + 1).toString().padLeft(2, '0')}", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                                InkWell(
                                    onTap: () {
                                      context.read<PolicyProvider>().remove(index);
                                    },
                                    child: Image.asset(AppAssets.iconDelectRed2, height: 24.h, width: 24.h))
                              ],
                            ),
                            SizedBox(height: 10.h),
                            BahamasTextFormField(
                              hintText: "Add question",
                            ),
                          ],
                        );
                      });
                },
              ),
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: BahamasTextFormField(
                      label: "Launch Date",
                      hintText: "Start",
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
                      hintText: "End",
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
              Consumer<PollsProvider>(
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
                        value: controller.result,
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
                  onTap: () {},
                  buttonText: 'Save Changes'),
              SizedBox(height: 40.h)
            ],
          ),
        ),
      ),
    );
  }
}
