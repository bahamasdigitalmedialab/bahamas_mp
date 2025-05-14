import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsAndPoliciesScreen extends StatefulWidget {
  const TermsAndPoliciesScreen({super.key});

  @override
  State<TermsAndPoliciesScreen> createState() => _TermsAndPoliciesScreenState();
}

class _TermsAndPoliciesScreenState extends State<TermsAndPoliciesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Terms & policies'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
        child: Column(
          children: [
            CommonTitleAndIcon(
                text: "About Us",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.aboutUsScreen);
                }),
            CommonTitleAndIcon(
                text: "Terms & Condition",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.termsAndConditionScreen);
                }),
            CommonTitleAndIcon(
                text: "Privacy Policy",
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.privacyPolicyScreen);
                }),
          ],
        ),
      ),
    );
  }
}

class CommonTitleAndIcon extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const CommonTitleAndIcon({
    super.key,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50.h,
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: Offset(0, 0),
            ),
          ],
        ),
        margin: EdgeInsets.only(bottom: 20.h),
        child: Row(
          children: [
            BahamasTextWidget(
              text: text,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.blackBlue,
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 20.r,
              color: AppColors.black,
            )
          ],
        ),
      ),
    );
  }
}
