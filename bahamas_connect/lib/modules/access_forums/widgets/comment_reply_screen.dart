import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/access_forums/provider/access_forums_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CommentReplyScreen extends StatefulWidget {
  const CommentReplyScreen({super.key});

  @override
  State<CommentReplyScreen> createState() => _CommentReplyScreenState();
}

class _CommentReplyScreenState extends State<CommentReplyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Health'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Consumer<AccessForumsProvider>(
          builder: (BuildContext context, controller, Widget? child) {
            return controller.isTextFieldStatus == true
                ? SizedBox(
                    height: 60.h,
                    child: Row(
                      children: [
                        Expanded(
                            child: BahamasTextFormField(
                          hintText: 'Type a message...',
                          prefixIcon: Icon(Icons.search),
                        )),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () {
                            controller.openTextField(false);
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
                  )
                : SizedBox();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ClipRRect(borderRadius: BorderRadius.circular(35.r), child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 35.w, height: 35.w)),
                        SizedBox(width: 7.w),
                        BahamasTextWidget(text: "Guy Hawkins", color: AppColors.blackBlue, fontSize: 15.sp, fontWeight: FontWeight.w700),
                        SizedBox(width: 5.w),
                        Image.asset(AppAssets.iconRightBg, width: 14.w, height: 14.w),
                        Spacer(),
                        BahamasTextWidget(text: "7h", color: AppColors.grey, fontSize: 13.sp, fontWeight: FontWeight.w400),
                        SizedBox(width: 5.w),
                        GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (context) {
                                  return Consumer<AccessForumsProvider>(
                                    builder: (BuildContext context, controller, Widget? child) {
                                      return ListView(
                                        shrinkWrap: true,
                                        padding: EdgeInsets.only(left: 16.w, bottom: 40.h, right: 16.w, top: 5.h),
                                        children: [
                                          Center(
                                            child: Container(
                                              height: 3.h,
                                              width: 30.w,
                                              color: AppColors.blackBlue,
                                            ),
                                          ),
                                          SizedBox(height: 40.h),
                                          InkWell(
                                            onTap: () {
                                              controller.changeEdit(true);
                                              Navigator.of(context).pop();
                                              Navigator.pushNamed(context,AppRoutes.editThreadScreen);
                                            },
                                            child: Container(
                                              height: 45.h,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(100.r),
                                                  border: Border.all(color: controller.isSelected == true ? AppColors.primary : AppColors.transparent, width: 1.w)),
                                              child: Center(
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.edit, color: controller.isSelected == true ? AppColors.primary : AppColors.blackBlue),
                                                    SizedBox(width: 5.w),
                                                    BahamasTextWidget(
                                                        text: "Edit", color: controller.isSelected == true ? AppColors.primary : AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 15.h),
                                          InkWell(
                                            onTap: () {
                                              controller.changeEdit(false);
                                              Navigator.of(context).pop();
                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return AlertDialog(
                                                    contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                                                    backgroundColor: AppColors.white,
                                                    content: SizedBox(
                                                      height: 250.h,
                                                      child: Column(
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
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(100.r),
                                                  border: Border.all(color: controller.isSelected == false ? AppColors.primary : AppColors.transparent, width: 1.w)),
                                              child: Center(
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Image.asset(AppAssets.iconDelect, color: controller.isSelected == false ? AppColors.primary : AppColors.blackBlue, width: 20.w, height: 20.w),
                                                    SizedBox(width: 8.w),
                                                    BahamasTextWidget(
                                                        text: "Delete", color: controller.isSelected == false ? AppColors.primary : AppColors.blackBlue, fontSize: 18.sp, fontWeight: FontWeight.w700),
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
                      padding: EdgeInsets.only(left: 42.w),
                      child: BahamasTextWidget(
                          text:
                              "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus et ullamcorper praesent. Quam lorem nisi lobortis sed diam. Mi adipiscing amet enim metus eget senectus lacus.",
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
              BahamasTextWidget(text: "Replies", color: AppColors.blackBlue, fontSize: 12.sp, fontWeight: FontWeight.w700),
              SizedBox(height: 20.h),
              Consumer<AccessForumsProvider>(
                builder: (BuildContext context, controller, Widget? child) {
                  return ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 7.w,
                        titleAlignment: ListTileTitleAlignment.top,
                        leading: ClipRRect(borderRadius: BorderRadius.circular(40.r), child: Image.asset(AppAssets.user1, fit: BoxFit.cover, width: 40.w, height: 40.w)),
                        title: Row(
                          children: [
                            BahamasTextWidget(text: "tobi", color: AppColors.blackBlue, fontSize: 15.sp, fontWeight: FontWeight.w700),
                            SizedBox(width: 5.w),
                            Image.asset(AppAssets.iconRightBg, width: 14.w, height: 14.w),
                            SizedBox(width: 5.w),
                            BahamasTextWidget(text: "7h", color: AppColors.grey, fontSize: 13.sp, fontWeight: FontWeight.w400),
                          ],
                        ),
                        subtitle:
                            BahamasTextWidget(text: "Lorem ipsum dolor sit amet consectetur. ", textAlign: TextAlign.start, color: AppColors.blackBlue, fontSize: 12.sp, fontWeight: FontWeight.w400),
                        trailing: SizedBox(
                          width: 70.w,
                          child: InkWell(
                            onTap: () {
                              controller.openTextField(true);
                            },
                            child: Row(
                              children: [
                                Image.asset(AppAssets.iconReply, width: 20.w, height: 20.w),
                                SizedBox(width: 5.w),
                                BahamasTextWidget(text: "Reply", color: AppColors.primary, fontSize: 12.sp, fontWeight: FontWeight.w600),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
