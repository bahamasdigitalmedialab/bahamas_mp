import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/access_forums/provider/access_forums_provider.dart';
import 'package:bahamas_connect/modules/access_forums/provider/thread_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';

class CommentListScreen extends StatefulWidget {
  final String pageTitle;

  const CommentListScreen({super.key, required this.pageTitle});

  @override
  State<CommentListScreen> createState() => _CommentListScreenState();
}

class _CommentListScreenState extends State<CommentListScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final threadProvider =
          Provider.of<ThreadProvider>(context, listen: false);
      log("this is selected thread ${threadProvider.selectedThread}");
      await threadProvider.fetchThreadList(threadProvider.selectedThread);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: widget.pageTitle, isCenter: true,),
      body: Padding(
        padding: EdgeInsets.only(top: 10.h),
        child: Consumer<ThreadProvider>(
          builder: (context, threadProvider, child) {
            final thread = threadProvider.threadListModel?.data.docs ?? [];
            log("this is thread list ==> $thread , ${thread.length}");

            return threadProvider.isLoading
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                :
                       RefreshIndicator(onRefresh: () =>threadProvider.fetchThreadList(threadProvider.selectedThread),
                         child: ListView(
                          children: [
                            if(thread.isEmpty ?? true)
                              SizedBox(
                                  height: MediaQuery.of(context).size.height * 0.7,
                                  child: Center(child: Text("No Thread found"),)),
                            if(thread.isNotEmpty ?? false)
                            ListView.builder(
                              shrinkWrap: true,
                                    itemCount: thread.length,
                                    physics: AlwaysScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      final threadData = thread[index];

                                      final timeAgo = changeDateFormatDHA(threadData.createdAt);

                                      return thread.isEmpty
                                          ? Center(
                                              child: Text(
                                                "no forum found for this Category",
                                                style: TextStyle(
                                                    color: AppColors.grey,
                                                    fontSize: 13.sp,
                                                    fontWeight: FontWeight.w400),
                                              ),
                                            )
                                          : Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16.w, vertical: 10.h),
                                              child: InkWell(
                                                onTap: () {
                                                  threadProvider.selectedThreadId = threadData.id;
                                                  threadProvider.selectedThreadImage = threadData.createdBy.image;
                                                  threadProvider.selectedThreadUserName = threadData.createdBy.name;
                                                  threadProvider.selectedThreadTitle = threadData.title;
                                                  threadProvider.contentController.text = threadData.content!;

                                                  // Navigator.of(context).pop();

                                                  Navigator.pushNamed(
                                                      context, AppRoutes.commentReplyScreen,
                                                      arguments: {
                                                        "pageTitle": widget.pageTitle,
                                                        "threadId": threadData.id
                                                      });
                                                },
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      padding: EdgeInsets.all(10.r),
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color:
                                                                Colors.black.withOpacity(0.2),
                                                            blurRadius: 4,
                                                            offset: Offset(0, 0),
                                                          ),
                                                        ],
                                                        borderRadius: BorderRadius.circular(12),
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius.circular(35.r),
                                                                child: CachedNetworkImage(
                                                                  errorWidget: (context, url, error) => Image.asset("assets/images/man.png"),
                                                                    imageUrl: threadData
                                                                            ?.createdBy.image ??
                                                                        '',
                                                                    fit: BoxFit.cover,
                                                                    width: 35.w,
                                                                    height: 35.w),
                                                              ),
                                                              SizedBox(width: 7.w),
                                                              BahamasTextWidget(
                                                                  text: threadData
                                                                      ?.createdBy.name,
                                                                  color: AppColors.blackBlue,
                                                                  fontSize: 15.sp,
                                                                  fontWeight: FontWeight.w700),
                                                              SizedBox(width: 5.w),
                                                              Image.asset(AppAssets.iconRightBg,
                                                                  width: 14.w, height: 14.w),
                                                              Spacer(),
                                                              BahamasTextWidget(
                                                                  text: timeAgo ?? "N/a",
                                                                  color: AppColors.grey,
                                                                  fontSize: 13.sp,
                                                                  fontWeight: FontWeight.w400),
                                                              SizedBox(width: 5.w),
                                                              GestureDetector(
                                                                  onTap: () {
                                                                    showModalBottomSheet(
                                                                      context: context,
                                                                      builder: (context) {
                                                                        return Consumer<
                                                                            AccessForumsProvider>(
                                                                          builder: (BuildContext
                                                                                  context,
                                                                              controller,
                                                                              Widget? child) {
                                                                            return ListView(
                                                                              shrinkWrap: true,
                                                                              padding: EdgeInsets
                                                                                  .only(
                                                                                      left:
                                                                                          16.w,
                                                                                      bottom:
                                                                                          40.h,
                                                                                      right:
                                                                                          16.w,
                                                                                      top: 5.h),
                                                                              children: [
                                                                                Center(
                                                                                  child:
                                                                                      Container(
                                                                                    height: 3.h,
                                                                                    width: 30.w,
                                                                                    color: AppColors
                                                                                        .blackBlue,
                                                                                  ),
                                                                                ),
                                                                                SizedBox(
                                                                                    height:
                                                                                        40.h),
                                                                                InkWell(
                                                                                  onTap: () {
                                                                                    threadProvider.selectedThreadId = threadData?.id;
                                                                                    threadProvider.selectedThreadImage = threadData?.createdBy.image;
                                                                                    threadProvider.selectedThreadUserName = threadData?.createdBy.name;
                                                                                    threadProvider.selectedThreadTitle = threadData?.title;
                                                                                    threadProvider.contentController.text = threadData!.content!;
                                                                                    controller.changeEdit(true);
                                                                                    // Navigator.of(context).pop();
                                                                                    Navigator.pushNamed(context,AppRoutes.editThreadScreen);
                                                                                  },
                                                                                  child:
                                                                                      Container(
                                                                                    height:
                                                                                        45.h,
                                                                                    width: double
                                                                                        .infinity,
                                                                                    decoration: BoxDecoration(
                                                                                        borderRadius:
                                                                                            BorderRadius.circular(100
                                                                                                .r),
                                                                                        border: Border.all(
                                                                                            color: controller.isSelected == true
                                                                                                ? AppColors.primary
                                                                                                : AppColors.transparent,
                                                                                            width: 1.w)),
                                                                                    child:
                                                                                        Center(
                                                                                      child:
                                                                                          Row(
                                                                                        crossAxisAlignment:
                                                                                            CrossAxisAlignment.center,
                                                                                        mainAxisAlignment:
                                                                                            MainAxisAlignment.center,
                                                                                        children: [
                                                                                          Icon(
                                                                                              Icons.edit,
                                                                                              color: controller.isSelected == true ? AppColors.primary : AppColors.blackBlue),
                                                                                          SizedBox(
                                                                                              width: 5.w),
                                                                                          BahamasTextWidget(
                                                                                              text: "Edit",
                                                                                              color: controller.isSelected == true ? AppColors.primary : AppColors.blackBlue,
                                                                                              fontSize: 18.sp,
                                                                                              fontWeight: FontWeight.w700),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                SizedBox(
                                                                                    height:
                                                                                        15.h),
                                                                                InkWell(
                                                                                  onTap: () {controller
                                                                                        .changeEdit(
                                                                                            false);
                                                                                    Navigator.of(
                                                                                            context)
                                                                                        .pop();
                                                                                    log("comments menu clicked");
                                                                                    showDialog(
                                                                                      context:
                                                                                          context,
                                                                                      builder:
                                                                                          (BuildContext
                                                                                              context) {
                                                                                        return AlertDialog(
                                                                                          contentPadding: EdgeInsets.symmetric(
                                                                                              vertical: 10.h,
                                                                                              horizontal: 10.w),
                                                                                          backgroundColor:
                                                                                              AppColors.white,
                                                                                          content:
                                                                                              SizedBox(
                                                                                            height:
                                                                                                250.h,
                                                                                            child:
                                                                                                Column(
                                                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                                                              children: [
                                                                                                Row(
                                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                                  children: [
                                                                                                    SizedBox(height: 30.h, width: 30.w),
                                                                                                    Image.asset(AppAssets.iconDeleteCircle, height: 100.w, width: 100.w),
                                                                                                    InkWell(
                                                                                                        onTap: () {
                                                                                                          Navigator.of(context).pop();
                                                                                                        },
                                                                                                        child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                                                                                  ],
                                                                                                ),
                                                                                                SizedBox(height: 10.h),
                                                                                                BahamasTextWidget(
                                                                                                  text: "Are you sure?",
                                                                                                  fontSize: 20.sp,
                                                                                                  fontWeight: FontWeight.w600,
                                                                                                  color: AppColors.blackBlue,
                                                                                                ),
                                                                                                BahamasTextWidget(
                                                                                                  text: "Are you sure you want to Delete this Thread?",
                                                                                                  fontSize: 16.sp,
                                                                                                  fontWeight: FontWeight.w400,
                                                                                                  color: AppColors.grey,
                                                                                                ),
                                                                                                SizedBox(height: 15.h),
                                                                                                Padding(
                                                                                                  padding: EdgeInsets.symmetric(horizontal: 45.w),
                                                                                                  child: BahamasButton(
                                                                                                    height: 40.h,
                                                                                                    textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                                                                                    radius: BorderRadius.circular(50.r),
                                                                                                    onTap: () {
                                                                                                      // Navigator.of(context).pop();
                                                                                                      threadProvider.deleteThread(threadData!.id);
                                                                                                      Navigator.of(
                                                                                                          context)
                                                                                                          .pop();
                                                                                                      log("confirm Delete thread");
                                                                                                    },
                                                                                                    buttonText: 'Yes, Confirm',
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                    );
                                                                                  },
                                                                                  child:
                                                                                      Container(
                                                                                    height:
                                                                                        45.h,
                                                                                    width: double
                                                                                        .infinity,
                                                                                    decoration: BoxDecoration(
                                                                                        borderRadius:
                                                                                            BorderRadius.circular(100
                                                                                                .r),
                                                                                        border: Border.all(
                                                                                            color: controller.isSelected == false
                                                                                                ? AppColors.primary
                                                                                                : AppColors.transparent,
                                                                                            width: 1.w)),
                                                                                    child:
                                                                                        Center(
                                                                                      child:
                                                                                          Row(
                                                                                        crossAxisAlignment:
                                                                                            CrossAxisAlignment.center,
                                                                                        mainAxisAlignment:
                                                                                            MainAxisAlignment.center,
                                                                                        children: [
                                                                                          Image.asset(
                                                                                              AppAssets.iconDelect,
                                                                                              color: controller.isSelected == false ? AppColors.primary : AppColors.blackBlue,
                                                                                              width: 20.w,
                                                                                              height: 20.w),
                                                                                          SizedBox(
                                                                                              width: 8.w),
                                                                                          BahamasTextWidget(
                                                                                              text: "Delete",
                                                                                              color: controller.isSelected == false ? AppColors.primary : AppColors.blackBlue,
                                                                                              fontSize: 18.sp,
                                                                                              fontWeight: FontWeight.w700),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            );
                                                                          },
                                                                        );
                                                                      },
                                                                    );
                                                                  },
                                                                  child: Icon(
                                                                    Icons.more_horiz_outlined,
                                                                    color: AppColors.blackBlue,
                                                                  ))
                                                            ],
                                                          ),
                                                          SizedBox(height: 10.h),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(left: 42.w),
                                                            child: BahamasTextWidget(
                                                                text: threadData?.content,
                                                                textAlign: TextAlign.start,
                                                                color: AppColors.grey,
                                                                fontSize: 13.sp,
                                                                fontWeight: FontWeight.w400),
                                                          ),
                                                          SizedBox(height: 8.h),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(height: 10.h),
                                                    Row(
                                                      children: [
                                                        Image.asset(AppAssets.iconComment,
                                                            width: 15.w, height: 15.w),
                                                        SizedBox(width: 5.w),
                                                        BahamasTextWidget(
                                                            text:
                                                                "${threadData?.commentCount} replies",
                                                            color: AppColors.blackBlue,
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w500),
                                                      ],
                                                    )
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
      ),
    );
  }
}
