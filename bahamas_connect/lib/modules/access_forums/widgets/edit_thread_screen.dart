import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/access_forums/provider/thread_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';

class EditThreadScreen extends StatefulWidget {
  // final String imageUrl;
  // final String content;
  // final String name;
  const EditThreadScreen({super.key });


  @override
  State<EditThreadScreen> createState() => _EditThreadScreenState();
}

class _EditThreadScreenState extends State<EditThreadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Edit thread'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Consumer<ThreadProvider>(builder: (context, threadProvider, child) {
            return  SizedBox(
              // height: 60.h,
              child: Row(
                children: [
                  Expanded(
                      child: BahamasTextFormField(
                        controller:threadProvider.contentController,
                        hintText: 'Type a message...',
                        prefixIcon: Icon(Icons.search),
                        maxLines: null,

                      )),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      threadProvider.editThread(threadProvider.selectedThreadId);
                      FocusManager.instance.primaryFocus?.unfocus();
        
                    },
                    child: Container(
                      height: 50.h,
                      width: 50.w,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppColors.primary),
                      child: Center(
                        child: Icon(Icons.send_rounded, color: AppColors.white),
                      ),
                    ),
                  )
                ],
              ),
            );
          },)
        
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
          child: Consumer<ThreadProvider>(builder: (context, threadProvider, child) {
            return  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(borderRadius: BorderRadius.circular(35.r),
                        child: CachedNetworkImage(errorWidget: (context, url, error) => Image.asset("assets/images/man.png"),
                           imageUrl:  threadProvider.selectedThreadImage, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                    SizedBox(width: 7.w),
                    BahamasTextWidget(text:threadProvider.selectedThreadUserName, color: AppColors.blackBlue, fontSize: 15.sp, fontWeight: FontWeight.w700),
                    SizedBox(width: 5.w),
                    Image.asset(AppAssets.iconRightBg, width: 14.w, height: 14.w),
                  ],
                ),
                SizedBox(height: 10.h),
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(.08),
                    border: Border.all(color: AppColors.secondary, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BahamasTextWidget(
                        text: threadProvider.contentController.text,
                          // text:threadProvider.selectedThreadContent
                          // ,
                          textAlign: TextAlign.start,
                          color: AppColors.grey,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400)
                    ],
                  ),
                ),
              ],
            );
          },),

        ),
      ),
    );
  }
}
