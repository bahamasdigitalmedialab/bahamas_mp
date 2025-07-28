import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/core/utils/utils.dart';
import 'package:bahamas_connect/modules/notification/providers/notification_provider.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List daysList = ["Today", "Yesterday", "Earlier"];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        final provider =
            Provider.of<NotificationProvider>(context, listen: false);
        provider.fetchNotifications();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();
    final groups = provider.groupedNotifications;

    return Scaffold(
      appBar: CommonAppbar(
        title: 'Notification',
        actions: PopupMenuButton(
          color: AppColors.white,
          offset: Offset(0, 40),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onSelected: (value) {
            if (groups.isEmpty) {
              Utils.toastMessage("No notifications found");
            } else if (value == 0) {
              provider.readNotification();
              // Handle Read All
            } else if (value == 1) {
              provider.unReadNotification();

              // Handle Unread All
            } else if (value == 2) {
              provider.deleteNotification();

              // Handle Delete AllObboarding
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
                      Image.asset(AppAssets.iconReadAll,
                          height: 30.w, width: 30.w),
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
                      Image.asset(AppAssets.iconUnreadAll,
                          height: 30.w, width: 30.w),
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
                  Image.asset(AppAssets.iconDelectRed,
                      height: 30.w, width: 30.w),
                  SizedBox(width: 8.w),
                  BahamasTextWidget(
                    text: "Delete All",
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
            child:
                Image.asset(AppAssets.iconPopUpMenu, height: 30.w, width: 30.w),
          ),
        ),
      ),
      body: Consumer<NotificationProvider>(
        builder: (context, notificationProvider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: () {
              return provider.fetchNotifications();
            },
            child: ListView(
              physics: AlwaysScrollableScrollPhysics(),
              children: [
                if (groups.isEmpty)
                  SizedBox(
                      height: MediaQuery.of(context).size.height * 0.9,
                      child: Center(
                          child: BahamasTextWidget(
                              text: "No notifications found."))),
                if (groups.isNotEmpty)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: groups.length,
                    padding:
                        EdgeInsets.symmetric( vertical: 10.h),
                    itemBuilder: (context, index) {
                      // var daysName = daysList[index];
                      final group = groups[index];
                      final items = group.notifications;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin : EdgeInsets.only(left : 15.sp, bottom : 10.sp
                              ),
                              child: BahamasTextWidget(
                                text: group.id ?? "",
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black,
                              ),
                            ),
                            // BahamasTextWidget(
                            //   text: group.id,
                            //   fontSize: 14.sp,
                            //   fontWeight: FontWeight.w600,
                            //   color: AppColors.black,
                            // ),
                            Column(
                              children: items.map(
                                (noti) {
                                  return Slidable(
                                    closeOnScroll: true,
                                    endActionPane: ActionPane(
                                        extentRatio: .21,
                                        motion: const ScrollMotion(),
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              provider.deleteNotification(
                                                  notificationId: noti.id);
                                            },
                                            child: Container(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  .18,
                                              color: AppColors.red,
                                              child: Center(
                                                child: Image.asset(
                                                    AppAssets.iconDelect,
                                                    width: 25.w,
                                                    height: 25.w),
                                              ),
                                            ),
                                          )
                                        ]),
                                    child: InkWell(
                                      onTap: () => provider.readNotification(
                                          notificationId: noti.id),
                                      child: Container(
                                        // margin: EdgeInsets.only(bottom: 5),
                                        padding: EdgeInsets.symmetric(horizontal: 15.w,),
                                        color: noti.isRead ?  AppColors.white:AppColors.light2Blue ,
                                        child: ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: Image.asset(
                                              AppAssets.iconTemple,
                                              height: 40.w,
                                              width: 40.w),
                                          title: BahamasTextWidget(
                                            text: noti.title,
                                            fontSize: 16.sp,
                                            textAlign: TextAlign.start,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.black2424,
                                          ),
                                          subtitle: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              BahamasTextWidget(
                                                text: noti.message,
                                                fontSize: 11.sp,
                                                textAlign: TextAlign.start,
                                                maxLines: noti.isRead ? null : 2,
                                                overflow:noti.isRead ? TextOverflow.visible : TextOverflow.ellipsis,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors.black2424,
                                              ),
                                              SizedBox(height: 5.h),
                                              Align(
                                                alignment: Alignment.centerRight,
                                                child: BahamasTextWidget(
                                                  text: changeDateFormat(
                                                      noti.startDate),
                                                  fontSize: 11.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.black4848,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ).toList(),
                            ),
                            // ListView.builder(
                            //   padding: EdgeInsets.zero,
                            //   itemCount: 4,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   shrinkWrap: true,
                            //   itemBuilder: (BuildContext context, int index2) {
                            //     return Slidable(
                            //       endActionPane: ActionPane(extentRatio: .25, motion: const ScrollMotion(), children: [
                            //         Container(
                            //           width: MediaQuery.of(context).size.width * .23,
                            //           color: AppColors.red,
                            //           child: Center(
                            //             child: Image.asset(AppAssets.iconDelect, width: 25.w, height: 25.w),
                            //           ),
                            //         )
                            //       ]),
                            //       child: ListTile(
                            //         contentPadding: EdgeInsets.zero,
                            //         leading: Image.asset(AppAssets.iconTemple, height: 40.w, width: 40.w),
                            //         title: BahamasTextWidget(
                            //           text: "Lorem ipsum dolor sit amet ",
                            //           fontSize: 16.sp,
                            //           textAlign: TextAlign.start,
                            //           fontWeight: FontWeight.w600,
                            //           color: AppColors.black2424,
                            //         ),
                            //         subtitle: Column(
                            //           crossAxisAlignment: CrossAxisAlignment.start,
                            //           children: [
                            //             BahamasTextWidget(
                            //               text: "Eget tortor ultricies turpis at pellentesque fam",
                            //               fontSize: 11.sp,
                            //               textAlign: TextAlign.start,
                            //               fontWeight: FontWeight.w400,
                            //               color: AppColors.black2424,
                            //             ),
                            //             SizedBox(height: 5.h),
                            //             Align(
                            //               alignment: Alignment.centerRight,
                            //               child: BahamasTextWidget(
                            //                 text: "12:20  10/05/2024",
                            //                 fontSize: 11.sp,
                            //                 fontWeight: FontWeight.w400,
                            //                 color: AppColors.black4848,
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),
                          ],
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
