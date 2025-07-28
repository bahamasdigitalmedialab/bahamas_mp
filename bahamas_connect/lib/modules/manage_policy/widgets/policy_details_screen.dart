import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/manage_policy/provider/policy_provider.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/utils.dart';

class PolicyDetailsScreen extends StatefulWidget {
  final String policyId;
  const PolicyDetailsScreen({super.key, required this.policyId});

  @override
  State<PolicyDetailsScreen> createState() => _PolicyDetailsScreenState();
}

class _PolicyDetailsScreenState extends State<PolicyDetailsScreen> {
  List categoryList = ["News", "Article", "Policy", "Privacy"];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<PolicyProvider>(context, listen: false);
      provider.fetchPolicyDetail(widget.policyId);
    },);
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PolicyProvider>(context, listen: false);
    
    return Scaffold(
      appBar: CommonAppbar(title: 'Policy details'),
      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: () => provider.fetchPolicyDetail(widget.policyId),
          child: Consumer<PolicyProvider>(
            builder: (context, policyProvider, child) {
              final policydata = policyProvider.policyDetails;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BahamasTextWidget(text: "Privacy & Policy", color: AppColors.blackBlue, fontSize: 16.sp, fontWeight: FontWeight.w700),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                          decoration: BoxDecoration(color: policydata?.status == "Published" ? AppColors.green : AppColors.brown, borderRadius: BorderRadius.circular(28.r)),
                          child: Center(
                            child: BahamasTextWidget(text:policydata?.status, color: AppColors.white, fontSize: 10.sp, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
                      decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(10.r)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipRRect(borderRadius: BorderRadius.circular(35.r), child:
                              Image.network(policydata?.userId.image ?? "", 
                                  errorBuilder: (context, error, stackTrace) => Icon(Icons.error_outline_outlined),
                                  
                                  fit: BoxFit.cover, width: 35.w, height: 35.w)),
                              SizedBox(width: 10.w),
                              BahamasTextWidget(text: policydata?.userId.name, color: AppColors.blackBlue, fontSize: 12.sp, fontWeight: FontWeight.w600),
                              Spacer(),
                              // BahamasTextWidget(text: "(Transport Department)", color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          BahamasTextWidget(text: "Policy Description", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                          BahamasTextWidget(
                              text:
                            policydata?.description,
                              color: AppColors.grey,
                              textAlign: TextAlign.justify,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400),
                          SizedBox(height: 20.h),
                          BahamasTextWidget(text: "Policy Content", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                          BahamasTextWidget(
                              text:
                              policydata?.content,
                              color: AppColors.grey,
                              textAlign: TextAlign.justify,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400),
                          SizedBox(height: 20.h),
                          BahamasTextWidget(text: "Category Tags", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 27.h,
                            child: ListView.builder(
                              itemCount: policydata?.categoryTags.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                var categoryData = policydata?.categoryTags[index];
                                return Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                                  margin: EdgeInsets.only(right: 10.w),
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(30.r), color: AppColors.white),
                                  child: Center(
                                    child: BahamasTextWidget(text: categoryData, color: AppColors.blackBlue, fontSize: 13.sp, fontWeight: FontWeight.w600),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BahamasTextWidget(text: "Effective Date", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
                                  SizedBox(width: 5.w),
                                  BahamasTextWidget(text: changeDateFormatDHA(policydata?.effectiveDate), textAlign: TextAlign.start, color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500)
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BahamasTextWidget(text: "Last Update", color: AppColors.blackBlue, fontSize: 14.sp, fontWeight: FontWeight.w600),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(AppAssets.iconCalender, width: 14.w, height: 14.w),
                                  SizedBox(width: 5.w),
                                  BahamasTextWidget(text: changeDateFormatDHA(policydata?.updatedAt), textAlign: TextAlign.start, color: AppColors.grey, fontSize: 10.sp, fontWeight: FontWeight.w500)
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },

          ),
        ),
      ),
    );
  }
}
