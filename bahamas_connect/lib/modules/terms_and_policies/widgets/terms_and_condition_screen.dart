import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsAndConditionScreen extends StatelessWidget {
  const TermsAndConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Terms & Conditions"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
          child: Column(
            children: [
              BahamasTextWidget(
                textAlign: TextAlign.justify,
                text: "Lorem ipsum dolor be applied fully and affect to your use of this Website. By using this Website, you agreed to accept all terms and conditions written in here. You must not use this Website if you disagree with any of these Website Standard Terms and Conditions.",
                color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(
                textAlign: TextAlign.justify,
                text:"Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus.",
                color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 20.h),
              BahamasTextWidget(
                textAlign: TextAlign.justify,
                text: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi." ,
                color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
