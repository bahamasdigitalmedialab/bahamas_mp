import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  Map<int, Set<int>> selectedOptions = {};
  TextEditingController feedbackTextController = TextEditingController();
  Map<int, int?> selectedSingleOption = {};

  int selectedOption = 0;
  List eventRoleList = ["Excellent", "Good", "Average", "Poor"];
  List eventAspectList = ["Speaker Presentations", "Networking Opportunities", "Venue & arrangements", "Other (Text Box)"];
  List eventRateList = ["Yes", "No"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Review'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Event Name',
                          style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.green,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(
                            'General Event',
                            style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12.sp),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Date & time',
                          style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                        ),
                        Text(
                          '05 March 2025',
                          style: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.h),
                    Text(
                      'Brief Description',
                      style: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.blackBlue),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus',
                      style: GoogleFonts.poppins(fontSize: 12.sp, color: AppColors.grey, fontWeight: FontWeight.normal),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              /// Question 1
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                    color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "1. How would you rate the event overall? ",
                      style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                    ),
                    SizedBox(height: 8.h),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(4, (index) {
                          return Row(
                            children: [
                              SizedBox(
                                width: 20.w,
                                child: Radio<int>(
                                  fillColor: WidgetStateProperty.all(AppColors.secondary),
                                  overlayColor: WidgetStateProperty.all(AppColors.secondary),
                                  value: index,
                                  groupValue: selectedOption,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedOption = value!;
                                    });
                                  },
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                eventRoleList[index],
                                style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ),
                            ],
                          );
                        })),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              /// Question 2
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                    color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "2. What aspect of the event did you find most valuable?",
                      style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                    ),
                    SizedBox(height: 8.h),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(4, (index) {
                          return Row(
                            children: [
                              SizedBox(
                                width: 20.w,
                                child: Checkbox(
                                    fillColor: WidgetStateProperty.all(AppColors.secondary), overlayColor: WidgetStateProperty.all(AppColors.secondary), value: true, onChanged: (bool? value) {}),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                eventRoleList[index],
                                style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ),
                            ],
                          );
                        })),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              /// Question 3
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                    color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "3. What improvements would you suggest for future events?",
                      style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.secondary, width: 1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: TextFormField(
                        maxLines: 4,
                        cursorColor: AppColors.grey,
                        style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                        decoration: InputDecoration(
                            hintText: "Type your response...",
                            hintStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.grey),
                            contentPadding: EdgeInsets.all(10.r),
                            border: InputBorder.none),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              /// Question 4
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                    color: AppColors.white, borderRadius: BorderRadius.circular(8.0), boxShadow: [BoxShadow(color: AppColors.black.withOpacity(.3), offset: Offset(0, 0), blurRadius: 6.r)]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "4. How would you rate the event overall?",
                      style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                    ),
                    SizedBox(height: 8.h),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(2, (index) {
                          return Row(
                            children: [
                              SizedBox(
                                width: 20.w,
                                child: Radio<int>(
                                  fillColor: WidgetStateProperty.all(AppColors.secondary),
                                  overlayColor: WidgetStateProperty.all(AppColors.secondary),
                                  value: index,
                                  groupValue: selectedOption,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedOption = value!;
                                    });
                                  },
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                eventRateList[index],
                                style: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w500, color: AppColors.blackBlue),
                              ),
                            ],
                          );
                        })),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              /// Button
              BahamasButton(radius: BorderRadius.circular(100.r), onTap: () {}, buttonText: 'Submit Feedback'),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
