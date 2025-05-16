import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/manage_policy/provider/policy_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddNewPolicyScreen extends StatelessWidget {
  const AddNewPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Add new policy'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BahamasTextFormField(
                label: "Policy Title",
                hintText: "Enter policy title",
                // inputFormatters: [LengthLimitingTextInputFormatter(15)],
              ),
              BahamasTextFormField(
                label: "Policy Description",
                hintText: "Enter small description",
                maxLines: 5,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              ),
              BahamasTextFormField(
                label: "Full Policy Content",
                hintText: "Enter policy content",
                maxLines: 5,
                inputFormatters: [LengthLimitingTextInputFormatter(300)],
                onChanged: (val) {
                  context.read<PolicyProvider>().policyProviderSS();
                },
                controller: context.read<PolicyProvider>().policyContentController,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Image.asset(AppAssets.iconEmoji, height: 12.w, width: 12.w),
                  SizedBox(width: 15.w),
                  Image.asset(AppAssets.iconHess, height: 12.w, width: 12.w),
                  SizedBox(width: 15.w),
                  Image.asset(AppAssets.iconChane, height: 12.w, width: 12.w),
                  Spacer(),
                  Consumer<PolicyProvider>(
                    builder: (BuildContext context, controller, Widget? child) =>
                        Text("${controller.policyContentController.text.length}/300", style: GoogleFonts.montserrat(fontSize: 13.sp, fontWeight: FontWeight.w500, color: AppColors.grey)),
                  )
                ],
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(text: "Category Tags", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
              SizedBox(height: 10.h),
              Consumer<PolicyProvider>(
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
                        hint: Text('Select category'),
                        isExpanded: true,
                        underline: SizedBox(),
                        value: controller.category,
                        icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 27.r),
                        items: controller.categoryList.map((area) {
                          return DropdownMenuItem(
                              value: area,
                              child: Text(
                                area.toString(),
                                style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ));
                        }).toList(),
                        onChanged: (value) {
                          controller.changeCategory((value ?? "").toString());
                        },
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(text: "Effective Date", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
              SizedBox(height: 10.h),
              Consumer<PolicyProvider>(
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
                      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 17.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BahamasTextWidget(
                              text: controller.selectedDate != null ? DateFormat('dd MMM yyyy').format(controller.selectedDate!) : "Select date",
                              color: controller.selectedDate != null ? AppColors.blackBlue : AppColors.placeholder,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500),
                          GestureDetector(onTap: () => controller.pickDate(context), child: Image.asset(AppAssets.iconCalender2, height: 20.w, width: 20.w)),
                        ],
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
                  buttonText: 'Publish'),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
