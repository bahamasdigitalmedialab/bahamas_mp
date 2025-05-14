import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List daysList = ["Today", "Yesterday", "Monday"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(
        title: 'Notification',
        actions: PopupMenuButton(
          color: AppColors.white,
          offset: Offset(0, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onSelected: (value) {
            if (value == 0) {
              // Handle Read All
            } else if (value == 1) {
              // Handle Unread All
            } else if (value == 2) {
              // Handle Delete All
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              height: 48.h,
              value: 0,
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(AppAssets.iconReadAll, height: 30.w, width: 30.w),
                      SizedBox(width: 8.w),
                      BahamasTextWidget(
                        text: "Read All",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black0303,
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    height: 1.h,
                    width: double.infinity,
                    color: AppColors.lightDivider,
                  )
                ],
              ),
            ),
            PopupMenuItem(
              height: 48.h,
              value: 1,
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(AppAssets.iconUnreadAll, height: 30.w, width: 30.w),
                      SizedBox(width: 8.w),
                      BahamasTextWidget(
                        text: "Unread All",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black0303,
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    height: 1.h,
                    width: double.infinity,
                    color: AppColors.lightDivider,
                  )
                ],
              ),
            ),
            PopupMenuItem(
              height: 40.h,
              value: 2,
              child: Row(
                children: [
                  Image.asset(AppAssets.iconDelectRed, height: 30.w, width: 30.w),
                  SizedBox(width: 8.w),
                  BahamasTextWidget(
                    text: "Delete",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black0303,
                  )
                ],
              ),
            ),
          ],
          child: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Image.asset(AppAssets.iconPopUpMenu, height: 30.w, width: 30.w),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: daysList.length,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        itemBuilder: (context, index) {
          var daysName = daysList[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BahamasTextWidget(
                  text: daysName,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
                ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 4,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index2) {
                    return Slidable(
                      endActionPane: ActionPane(extentRatio: .25, motion: const ScrollMotion(), children: [
                        Container(
                          width: MediaQuery.of(context).size.width * .23,
                          color: AppColors.red,
                          child: Center(
                            child: Image.asset(AppAssets.iconDelect, width: 25.w, height: 25.w),
                          ),
                        )
                      ]),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Image.asset(AppAssets.iconTemple, height: 40.w, width: 40.w),
                        title: BahamasTextWidget(
                          text: "Lorem ipsum dolor sit amet ",
                          fontSize: 16.sp,
                          textAlign: TextAlign.start,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black2424,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BahamasTextWidget(
                              text: "Eget tortor ultricies turpis at pellentesque fam",
                              fontSize: 11.sp,
                              textAlign: TextAlign.start,
                              fontWeight: FontWeight.w400,
                              color: AppColors.black2424,
                            ),
                            SizedBox(height: 5.h),
                            Align(
                              alignment: Alignment.centerRight,
                              child: BahamasTextWidget(
                                text: "12:20  10/05/2024",
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.black4848,
                              ),
                            ),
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
    );
  }
}
