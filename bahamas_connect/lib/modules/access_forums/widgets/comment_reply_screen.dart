import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/access_forums/provider/access_forums_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/services/local/local_config.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../main.dart';
import '../provider/thread_provider.dart';

class CommentReplyScreen extends StatefulWidget {
  final String pageTitle;
  final String threadId;

  const CommentReplyScreen(
      {super.key, required this.pageTitle, required this.threadId});

  @override
  State<CommentReplyScreen> createState() => _CommentReplyScreenState();
}

class _CommentReplyScreenState extends State<CommentReplyScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final threadProvider =
          Provider.of<ThreadProvider>(context, listen: false);
      log("this is selected thread ${widget.threadId}");
      threadProvider.fetchThreadComments(widget.threadId);
      threadProvider.fetchThreadDetail(widget.threadId);
    });
  }
  @override
  Widget build(BuildContext context) {
    final userId = sp?.getString(LocalConfig.mpId);
    log("this is userId $userId");
    return Scaffold(
      appBar: CommonAppbar(title: widget.pageTitle),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Consumer2<AccessForumsProvider, ThreadProvider>(
          builder: (BuildContext context, controller, threadProvider,
              Widget? child) {
            return threadProvider.isTextFieldStatus == true
                ? SizedBox(
                    height: 65.h,
                    child: Row(
                      children: [
                        Expanded(
                            child: BahamasTextFormField(
                          isValidator: false,
                          controller: threadProvider.commentController,
                          hintText: 'Type a message...',
                          prefixIcon: Icon(Icons.search),
                        )),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () async {
                            if (threadProvider.isLoading) {
                            } else if (threadProvider.commentController.text
                                .trim()
                                .isNotEmpty) {
                              if (threadProvider.isEditingComment == false) {
                                await threadProvider.commentOnthread(
                                  widget.threadId,
                                );
                              } else {
                                await threadProvider.editComment(
                                  threadProvider.selectedCommentId,
                                  widget.threadId,
                                );
                              }
                            } else {
                              log('empty controller add reply called $userId and ${widget.threadId} & ${threadProvider.isEditingComment}');

                              FocusManager.instance.primaryFocus?.unfocus();
                              threadProvider.openTextField(false);
                            }
                            // log('add reply called $userId and ${widget.threadId} & is edit ${threadProvider.isEditingComment}');
                          },
                          child: Container(
                            height: 50.h,
                            width: 50.w,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                color: AppColors.primary),
                            child: Center(
                              child: Icon(Icons.send_rounded,
                                  color: AppColors.white),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                : SizedBox();
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Consumer<ThreadProvider>(
          builder: (context, threadProvider, child) {
            final threadDetails = threadProvider.threadDetailModel?.data;
            final threadcommments = threadProvider.threadWithCommentModel?.data;
            final thread = threadProvider.threadWithCommentModel?.data.docs;

            return threadProvider.isLoading
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : RefreshIndicator(
                    onRefresh: () {
                      threadProvider.fetchThreadDetail(widget.threadId);

                      return threadProvider
                          .fetchThreadComments(widget.threadId);
                    },
                    child: SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: threadDetails == null
                          ? Center(
                              child: BahamasTextWidget(text: "No Data Found"),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10.r),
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
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(35.r),
                                            child: threadDetails.createdBy
                                                        .image.isEmpty ??
                                                    false
                                                ? Center(
                                                    child: Icon(Icons
                                                        .person_outline_rounded),
                                                  )
                                                : CachedNetworkImage(
                                                    // placeholder: (context,
                                                    //         url) =>
                                                    //     CircularProgressIndicator(),
                                                    imageUrl: threadDetails
                                                            .createdBy.image,
                                                placeholder: (context, url) => Container(
                                                  width: 35.w,
                                                  height: 35.w,
                                                  color: Color(0xffEAF7FB),
                                                  child: Icon(
                                                    Icons.person,
                                                    size: 30.w,
                                                    color: AppColors.primary,
                                                  ),
                                                ),
                                                errorWidget: (context, url, error) =>
                                                    Container(
                                                      width: 35.w,
                                                      height: 35.w,
                                                      color: Color(0xffEAF7FB),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 30.w,
                                                        color: AppColors.primary,
                                                      ),
                                                    ),
                                                    fit: BoxFit.cover,
                                                    width: 35.w,
                                                    height: 35.w),
                                          ),
                                          SizedBox(width: 7.w),
                                          BahamasTextWidget(
                                              text: threadDetails
                                                      .createdBy.name ??
                                                  "N/a",
                                              color: AppColors.blackBlue,
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w700),
                                          SizedBox(width: 5.w),
                                          Image.asset(AppAssets.iconRightBg,
                                              width: 14.w, height: 14.w),
                                          Spacer(),
                                          BahamasTextWidget(
                                              text: timeAgoSinceDate(
                                                      threadDetails
                                                          .createdAt) ??
                                                  "",
                                              color: AppColors.grey,
                                              fontSize: 13.sp,
                                              overflow: TextOverflow.ellipsis,
                                              fontWeight: FontWeight.w400),
                                          SizedBox(width: 5.w),
                                          GestureDetector(
                                              onTap: () {
                                                showModalBottomSheet(
                                                  context: context,
                                                  builder: (context) {
                                                    return Consumer<
                                                        AccessForumsProvider>(
                                                      builder:
                                                          (BuildContext context,
                                                              controller,
                                                              Widget? child) {
                                                        return Padding(
                                                          padding: EdgeInsets.only(
                                                              bottom:
                                                                  MediaQuery.of(
                                                                          context)
                                                                      .padding
                                                                      .bottom),
                                                          child: ListView(
                                                            shrinkWrap: true,
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 16.w,
                                                                    bottom:
                                                                        40.h,
                                                                    right: 16.w,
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
                                                                  height: 40.h),
                                                              InkWell(
                                                                onTap:
                                                                    () async {
                                                                  controller
                                                                      .changeEdit(
                                                                    true,
                                                                  );
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop();
                                                                  await Navigator.pushNamed(context,AppRoutes
                                                                        .editThreadScreen,
                                                                  ).then(
                                                                    (value) {
                                                                      threadProvider
                                                                          .fetchThreadList(
                                                                              threadProvider.selectedThreadId);
                                                                    },
                                                                  );
                                                                },
                                                                child:
                                                                    Container(
                                                                  height: 45.h,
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
                                                                  child: Center(
                                                                    child: Row(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      children: [
                                                                        Icon(
                                                                            Icons
                                                                                .edit,
                                                                            color: controller.isSelected == true
                                                                                ? AppColors.primary
                                                                                : AppColors.blackBlue),
                                                                        SizedBox(
                                                                            width:
                                                                                5.w),
                                                                        BahamasTextWidget(
                                                                            text:
                                                                                "Edit",
                                                                            color: controller.isSelected == true
                                                                                ? AppColors.primary
                                                                                : AppColors.blackBlue,
                                                                            fontSize: 18.sp,
                                                                            fontWeight: FontWeight.w700),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 15.h),
                                                              InkWell(
                                                                onTap: () {
                                                                  controller
                                                                      .changeEdit(
                                                                          false);
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop();
                                                                  showDialog(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (BuildContext
                                                                            context) {
                                                                      return AlertDialog(
                                                                        contentPadding: EdgeInsets.symmetric(
                                                                            vertical:
                                                                                10.h,
                                                                            horizontal: 10.w),
                                                                        backgroundColor:
                                                                            AppColors.white,
                                                                        content:
                                                                            SizedBox(
                                                                          height:
                                                                              250.h,
                                                                          child:
                                                                              Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.center,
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
                                                                                child: threadProvider.isLoading
                                                                                    ? Center(
                                                                                        child: CircularProgressIndicator(),
                                                                                      )
                                                                                    : BahamasButton(
                                                                                        height: 40.h,
                                                                                        textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                                                                        radius: BorderRadius.circular(50.r),
                                                                                        onTap: () {
                                                                                          threadProvider.deleteThread(threadDetails.id ?? widget.threadId);
                                                                                          Navigator.of(context).pop();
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
                                                                  height: 45.h,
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
                                                                  child: Center(
                                                                    child: Row(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      children: [
                                                                        Image.asset(
                                                                            AppAssets
                                                                                .iconDelect,
                                                                            color: controller.isSelected == false
                                                                                ? AppColors.primary
                                                                                : AppColors.blackBlue,
                                                                            width: 20.w,
                                                                            height: 20.w),
                                                                        SizedBox(
                                                                            width:
                                                                                8.w),
                                                                        BahamasTextWidget(
                                                                            text:
                                                                                "Delete",
                                                                            color: controller.isSelected == false
                                                                                ? AppColors.primary
                                                                                : AppColors.blackBlue,
                                                                            fontSize: 18.sp,
                                                                            fontWeight: FontWeight.w700),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                height: MediaQuery.of(
                                                                            context)
                                                                        .padding
                                                                        .bottom +
                                                                    25,
                                                              )
                                                            ],
                                                          ),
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
                                        padding: EdgeInsets.only(left: 42.w),
                                        child: BahamasTextWidget(
                                            text: threadDetails.content,
                                            textAlign: TextAlign.start,
                                            color: AppColors.grey,
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      SizedBox(height: 8.h),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 5.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    BahamasTextWidget(
                                        text: "Replies",
                                        color: AppColors.blackBlue,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700),
                                    InkWell(
                                      onTap: () {
                                        threadProvider.clearController();
                                        threadProvider.openTextField(true,
                                            isEditing: false);
                                      },
                                      child: Row(
                                        children: [
                                          Image.asset(AppAssets.iconReply,
                                              width: 20.w, height: 20.w),
                                          SizedBox(width: 5.w),
                                          BahamasTextWidget(
                                              text: "Reply",
                                              color: AppColors.primary,
                                              fontSize: 11.sp,
                                              fontWeight: FontWeight.w600),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h),
                                thread?.isEmpty ?? true
                                    ? Center(
                                        child:
                                            Text("No Replies for this thread"),
                                      )
                                    : ListView.builder(
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: thread?.length,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final replies = thread?[index];
                                          return ListTile(
                                            contentPadding: EdgeInsets.zero,
                                            horizontalTitleGap: 7.w,
                                            titleAlignment:
                                                ListTileTitleAlignment.center,
                                            leading: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(35.r),
                                              child: CachedNetworkImage(
                                                  // placeholder: (context, url) =>
                                                  //     CircularProgressIndicator(),
                                                  imageUrl:
                                                      replies?.userImage ?? "",
                                                  placeholder: (context, url) =>
                                                      Center(
                                                        child: Container(
                                                          width: 35.w,
                                                          height: 35.w,
                                                          color:
                                                              Color(0xffEAF7FB),
                                                          child: Icon(
                                                            Icons.person,
                                                            size: 30.sp,
                                                            color: AppColors
                                                                .primary,
                                                          ),
                                                        ),
                                                      ),
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      Container(
                                                        width: 35.w,
                                                        height: 35.w,
                                                        color:
                                                            Color(0xffEAF7FB),
                                                        child: Icon(
                                                          Icons.person,
                                                          size: 30.sp,
                                                          color:
                                                              AppColors.primary,
                                                        ),
                                                      ),
                                                  fit: BoxFit.cover,
                                                  width: 35.w,
                                                  height: 35.w),
                                            ),
                                            // Image.network(replies!.userImage ?? "", fit: BoxFit.cover, width: 40.w, height: 40.w)),
                                            title: Row(
                                              children: [
                                                BahamasTextWidget(
                                                    text: replies?.userName,
                                                    color: AppColors.blackBlue,
                                                    fontSize: 15.sp,
                                                    fontWeight:
                                                        FontWeight.w700),
                                                SizedBox(width: 5.w),
                                                Image.asset(
                                                    AppAssets.iconRightBg,
                                                    width: 14.w,
                                                    height: 14.w),
                                                SizedBox(width: 5.w),
                                                BahamasTextWidget(
                                                    text: timeAgoSinceDate(
                                                            replies!
                                                                .createdAt) ??
                                                        "",
                                                    color: AppColors.grey,
                                                    fontSize: 11.sp,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    fontWeight:
                                                        FontWeight.w400),
                                              ],
                                            ),
                                            subtitle: BahamasTextWidget(
                                                text: replies.content,
                                                textAlign: TextAlign.start,
                                                color: AppColors.blackBlue,
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400),
                                            trailing: InkWell(
                                              onTap: () {
                                                log("comment menu clicked");
                                                showModalBottomSheet(
                                                  context: context,
                                                  builder: (context) {
                                                    return Consumer<
                                                        AccessForumsProvider>(
                                                      builder:
                                                          (BuildContext context,
                                                              controller,
                                                              Widget? child) {
                                                        return ListView(
                                                          shrinkWrap: true,
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 16.w,
                                                                  bottom: 40.h,
                                                                  right: 16.w,
                                                                  top: 5.h),
                                                          children: [
                                                            Center(
                                                              child: Container(
                                                                height: 3.h,
                                                                width: 30.w,
                                                                color: AppColors
                                                                    .blackBlue,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                height: 40.h),
                                                            InkWell(
                                                              onTap: () {
                                                                controller
                                                                    .changeEdit(
                                                                        true);
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                                threadProvider
                                                                        .commentController
                                                                        .text =
                                                                    replies
                                                                        .content;
                                                                threadProvider
                                                                        .selectedCommentId =
                                                                    replies.id;
                                                                threadProvider
                                                                    .openTextField(
                                                                        true,
                                                                        isEditing:
                                                                            true);
                                                                // threadProvider.editComment(replies.id, threadDetails!.id);
                                                                // Navigator.pushNamed(
                                                                //   context,
                                                                //   AppRoutes
                                                                //       .editThreadScreen,);
                                                              },
                                                              child: Container(
                                                                height: 45.h,
                                                                width: double
                                                                    .infinity,
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(100
                                                                            .r),
                                                                    border: Border.all(
                                                                        color: controller.isSelected ==
                                                                                true
                                                                            ? AppColors
                                                                                .primary
                                                                            : AppColors
                                                                                .transparent,
                                                                        width: 1
                                                                            .w)),
                                                                child: Center(
                                                                  child: Row(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Icon(
                                                                          Icons
                                                                              .edit,
                                                                          color: controller.isSelected == true
                                                                              ? AppColors.primary
                                                                              : AppColors.blackBlue),
                                                                      SizedBox(
                                                                          width:
                                                                              5.w),
                                                                      BahamasTextWidget(
                                                                          text:
                                                                              "Edit",
                                                                          color: controller.isSelected == true
                                                                              ? AppColors
                                                                                  .primary
                                                                              : AppColors
                                                                                  .blackBlue,
                                                                          fontSize: 18
                                                                              .sp,
                                                                          fontWeight:
                                                                              FontWeight.w700),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                height: 20.h),
                                                            InkWell(
                                                              onTap: () {
                                                                controller
                                                                    .changeEdit(
                                                                        false);
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                                showDialog(
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (BuildContext
                                                                          context) {
                                                                    return AlertDialog(
                                                                      contentPadding: EdgeInsets.symmetric(
                                                                          vertical: 10
                                                                              .h,
                                                                          horizontal:
                                                                              10.w),
                                                                      backgroundColor:
                                                                          AppColors
                                                                              .white,
                                                                      content:
                                                                          SizedBox(
                                                                        height:
                                                                            250.h,
                                                                        child:
                                                                            Column(
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.center,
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
                                                                              text: "Are you sure you want to Delete this comment?",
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
                                                                                  log("confirm Delete comment");
                                                                                  // log(replies.id);
                                                                                  threadProvider.deleteComment(replies.id);
                                                                                  Navigator.of(context).pop();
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
                                                              child: Container(
                                                                height: 45.h,
                                                                width: double
                                                                    .infinity,
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(100
                                                                            .r),
                                                                    border: Border.all(
                                                                        color: controller.isSelected ==
                                                                                false
                                                                            ? AppColors
                                                                                .primary
                                                                            : AppColors
                                                                                .transparent,
                                                                        width: 1
                                                                            .w)),
                                                                child: Center(
                                                                  child: Row(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Image.asset(
                                                                          AppAssets
                                                                              .iconDelect,
                                                                          color: controller.isSelected == false
                                                                              ? AppColors
                                                                                  .primary
                                                                              : AppColors
                                                                                  .blackBlue,
                                                                          width: 20
                                                                              .w,
                                                                          height:
                                                                              20.w),
                                                                      SizedBox(
                                                                          width:
                                                                              8.w),
                                                                      BahamasTextWidget(
                                                                          text:
                                                                              "Delete",
                                                                          color: controller.isSelected == false
                                                                              ? AppColors
                                                                                  .primary
                                                                              : AppColors
                                                                                  .blackBlue,
                                                                          fontSize: 18
                                                                              .sp,
                                                                          fontWeight:
                                                                              FontWeight.w700),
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
                                                // threadProvider.openTextField(true);
                                              },
                                              child: Icon(Icons.more_vert),
                                            ),
                                          );
                                        },
                                      )
                              ],
                            ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
