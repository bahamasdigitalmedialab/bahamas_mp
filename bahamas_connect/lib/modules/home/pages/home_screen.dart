import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/utils/utils.dart';
import 'package:bahamas_connect/modules/home/provider/home_provider.dart';
import 'package:bahamas_connect/modules/massage/provider/chat_provider.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../components/bahamas_button.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/home/pages/profile_drawer.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:bahamas_connect/modules/home/widgets/horizontal_date_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:location/location.dart' as currentLocation;

import '../../../core/utils/app_date_time_formatter.dart';
import '../../../main.dart';
import '../../issues/widget/issues_reported_widgets.dart';
import '../../notification/providers/notification_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({required this.location, super.key});
  final String location;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final userId = sp?.getString("userId");
  @override
  void initState() {
    // TODO: implement initState
    final chatprovider = Provider.of<ChatProvider>(context, listen: false);
    chatprovider.getUserUnreadCount(userId);
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //
    //   final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    //   final homeProvider = Provider.of<HomeProvider>(context, listen: false);
    //   // final String date = "2025-05-20";
    //   final DateTime date = DateTime.now();
    //   final formatedDate =  DateTime.parse(date.toString()).toString();
    //   final date1 =  changeDateYMD(formatedDate);
    //   homeProvider.dateSelected = date1;
    //   await homeProvider.fetchHome(context,);
    //   await profileProvider.fetchProfile();
    //   // final authProvider = context.read<AuthenticationProvider>();
    //
    // });
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   final provider =
    //       Provider.of<NotificationProvider>(context, listen: false);
    //   var role = sp?.getStringList(LocalConfig.roles);
    //  if( role!.contains("Manage Notificatons")){
    //    provider.fetchNotifications();
    //  }
    // });
    super.initState();
  }
  String getRoleStatus() {
    final roles = sp?.getStringList(LocalConfig.roles);
    final hasA = roles!.contains("Forum Manager");
    final hasB = roles.contains("Message Access");

    if (hasA && hasB) return "Forums & Notifications";
    if (hasA) return "Forums";
    if (hasB) return "Notifications";

    return ""; // or return "none";
  }
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();
    final chatProvider = context.watch<ChatProvider>();
    bool anyNotification = provider.groupedNotifications.isNotEmpty;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        // final provider = Provider.of<DashboardProvider>(context, listen: false);
        // provider.setSelectedIndex(0);
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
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
                        Image.asset(AppAssets.logoutIcon,
                            height: 85.w, width: 100.w),
                        InkWell(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            child: Image.asset(AppAssets.iconClear,
                                height: 35.w, width: 35.w, fit: BoxFit.fill)),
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
                      text: "Are you sure you want Close the Application",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.grey,
                    ),
                    SizedBox(height: 15.h),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 45.w, vertical: 10.h),
                      child: BahamasButton(
                        height: 40.h,
                        textStyle: GoogleFonts.montserrat(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white),
                        radius: BorderRadius.circular(50.r),
                        onTap: () {
                          // Navigator.of(context).pop();
                          SystemNavigator.pop();
                          // log("confirm Delete thread");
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
      child: Scaffold(
        key: _key,
        drawer: ProfileDrawer(),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(100),
          child: Container(
            height: 100,
            padding: EdgeInsets.only(top: 30, left: 15, right: 15),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Consumer<ProfileProvider>(
              builder: (context, profileProvider, child) {
                final profile = profileProvider.profile?.data;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.myProfileScreen),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.network(
                        profile?.image ?? "",
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 50,
                            width: 50,
                            color: Color(0xffEAF7FB),
                            child: Icon(
                              Icons.person,
                              size: 25,
                              color: AppColors.primary,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  title: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      BahamasTextWidget(
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        text: profile?.name ?? "N/A",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  subtitle:widget.location.isEmpty ? SizedBox.shrink(): Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 15,
                      ),
                      BahamasTextWidget(
                        text: widget.location,
                        // profile?.currentLocation.Location() ?? "N/a",
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  trailing: SizedBox(
                    width: 100,
                    height: 18,
                    child: Row(
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            Navigator.pushNamed(
                                context, AppRoutes.notificationScreen);
                          },
                          icon: anyNotification
                              ? Stack(
                                  children: [
                                    Image.asset(
                                      height: 20.sp,
                                      width: 20.sp,
                                      AppAssets.bellIcon,
                                    ),
                                    Positioned(
                                        top: 0,
                                        right: 0,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: AppColors.red,
                                          ),
                                          height: 7.sp,
                                          width: 7.sp,
                                        ))
                                  ],
                                )
                              : Image.asset(
                                  AppAssets.bellIcon,
                                ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            _key.currentState?.openDrawer();
                          },
                          icon: Image.asset(
                            AppAssets.menuIcon,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        body: Consumer<HomeProvider>(builder: (context, homeProvider, child) {
          final homedata = homeProvider.homeData?.data;
          var role = sp?.getStringList(LocalConfig.roles);
          bool hasTodayEvents = homedata?.todayEventList != null &&
              homedata!.todayEventList!.isNotEmpty;
          return homeProvider.isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : RefreshIndicator(
                  onRefresh: () => homeProvider.fetchHome(context),
                  child: homedata == null
                      ? Center(
                          child: BahamasTextWidget(text: "Home Data Not Found"),
                        )
                      : Container(
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                            // horizontal: 15
                          ),
                          child: SingleChildScrollView(
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if(role!.contains("Manage Events & Projects"))
                                  HorizontalDatePicker(),
                                  // hSizedBox2,
                                  if(role.contains("Manage Events & Projects"))

                                  hasTodayEvents
                                      ? Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                BahamasTextWidget(
                                                  text: "Today",
                                                  textAlign: TextAlign.left,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.pushNamed(
                                                        context,
                                                        AppRoutes.eventCalender,
                                                      );
                                                    },
                                                    child: Text(
                                                      "View All",
                                                      style: TextStyle(
                                                          color: Color(
                                                              0xFF00778B)),
                                                    ))
                                              ],
                                            ),
                                            hSizedBox1,
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: AppColors.shadow,
                                                      blurRadius: 4),
                                                ],
                                              ),
                                              child: hasTodayEvents
                                                  ? Column(
                                                      children: homedata
                                                          .todayEventList!
                                                          .map(
                                                              (event) =>
                                                                  Padding(
                                                                    padding: const EdgeInsets
                                                                        .symmetric(
                                                                        vertical:
                                                                            12.0,
                                                                        horizontal:
                                                                            16.0),
                                                                    child: Row(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center,
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .min,
                                                                      children: [
                                                                        /// Time label
                                                                        // hSizedBox,
                                                                        SizedBox(
                                                                          width:
                                                                              60,
                                                                          child:
                                                                              Text(
                                                                            event.time ??
                                                                                "N/a",
                                                                            style:
                                                                                TextStyle(
                                                                              fontWeight: FontWeight.w500,
                                                                              color: Colors.black87,
                                                                            ),
                                                                          ),
                                                                        ),

                                                                        /// Event card
                                                                        Expanded(
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              Navigator.pushNamed(context, AppRoutes.liveEventDetails, arguments: {
                                                                                "eventId": event.id
                                                                              });
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              padding: const EdgeInsets.all(12),
                                                                              margin: const EdgeInsets.only(left: 8),
                                                                              decoration: BoxDecoration(
                                                                                color: Color(0xFFFFF1E8),
                                                                                borderRadius: BorderRadius.circular(16),
                                                                              ),
                                                                              child: Row(
                                                                                children: [
                                                                                  /// Event details
                                                                                  Expanded(
                                                                                    child: Column(
                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                      children: [
                                                                                        Text(
                                                                                          event?.title ?? "N/a",
                                                                                          style: TextStyle(
                                                                                            fontSize: 16,
                                                                                            fontWeight: FontWeight.bold,
                                                                                            color: Colors.black87,
                                                                                          ),
                                                                                        ),
                                                                                        const SizedBox(height: 4),
                                                                                        Text(
                                                                                          'Time ${event?.time}',
                                                                                          style: TextStyle(
                                                                                            fontSize: 13,
                                                                                            color: Colors.black54,
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),

                                                                                  /// Red dot
                                                                                  Container(
                                                                                    width: 16,
                                                                                    height: 16,
                                                                                    decoration: BoxDecoration(
                                                                                      color: Colors.red.shade100,
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                    child: Center(
                                                                                      child: Container(
                                                                                        width: 8,
                                                                                        height: 8,
                                                                                        decoration: BoxDecoration(
                                                                                          color: Colors.red,
                                                                                          shape: BoxShape.circle,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ))
                                                          .toList()
                                                          .sublist(
                                                              0,
                                                              homedata.todayEventList!
                                                                          .length >
                                                                      1
                                                                  ? 2
                                                                  : null))
                                                  : Center(
                                                      child: Text(
                                                          "No Event Found"),
                                                    ),
                                            ),
                                          ],
                                        )
                                      : SizedBox.shrink(),
                                  // Container(
                                  //   padding: const EdgeInsets.symmetric(vertical: 12),
                                  //   decoration: BoxDecoration(
                                  //     color: Colors.white,
                                  //     borderRadius: BorderRadius.circular(10),
                                  //     boxShadow: [
                                  //       BoxShadow(color: AppColors.shadow, blurRadius: 4),
                                  //     ],
                                  //   ),
                                  //   child: ListView.builder(
                                  //     itemCount: 2,
                                  //     shrinkWrap: true,
                                  //     physics: NeverScrollableScrollPhysics(),
                                  //
                                  //     itemBuilder: (context, index) {
                                  //       final event = homedata.todayEventList?[index];
                                  //   return    Padding(
                                  //       padding: const EdgeInsets.symmetric(
                                  //       vertical: 12.0, horizontal: 16.0),
                                  //       child: Row(
                                  //       crossAxisAlignment: CrossAxisAlignment.center,
                                  //       mainAxisSize: MainAxisSize.min,
                                  //       children: [
                                  //       /// Time label
                                  //       // hSizedBox,
                                  //       SizedBox(
                                  //       width: 60,
                                  //       child: Text(
                                  //       event?.time ?? "N/a",
                                  //       style: TextStyle(
                                  //       fontWeight: FontWeight.w500,
                                  //       color: Colors.black87,
                                  //       ),
                                  //       ),
                                  //       ),
                                  //
                                  //       /// Event card
                                  //       Expanded(
                                  //       child: Container(
                                  //       padding: const EdgeInsets.all(12),
                                  //       margin: const EdgeInsets.only(left: 8),
                                  //       decoration: BoxDecoration(
                                  //       color: Color(0xFFFFF1E8),
                                  //       borderRadius: BorderRadius.circular(16),
                                  //       ),
                                  //       child: GestureDetector(
                                  //       onTap: () {
                                  //       Navigator.pushNamed(context, AppRoutes.liveEventDetails,arguments: {
                                  //       "eventId" : event?.id
                                  //       });
                                  //       },
                                  //       child: Row(
                                  //       children: [
                                  //       /// Event details
                                  //       Expanded(
                                  //       child: Column(
                                  //       crossAxisAlignment:
                                  //       CrossAxisAlignment.start,
                                  //       children: [
                                  //       Text(
                                  //       event?.title ?? "N/a",
                                  //       style: TextStyle(
                                  //       fontSize: 16,
                                  //       fontWeight: FontWeight.bold,
                                  //       color: Colors.black87,
                                  //       ),
                                  //       ),
                                  //       const SizedBox(height: 4),
                                  //       Text(
                                  //       'Time ${event?.time}',
                                  //       style: TextStyle(
                                  //       fontSize: 13,
                                  //       color: Colors.black54,
                                  //       ),
                                  //       ),
                                  //       ],
                                  //       ),
                                  //       ),
                                  //
                                  //       /// Red dot
                                  //       Container(
                                  //       width: 16,
                                  //       height: 16,
                                  //       decoration: BoxDecoration(
                                  //       color: Colors.red.shade100,
                                  //       shape: BoxShape.circle,
                                  //       ),
                                  //       child: Center(
                                  //       child: Container(
                                  //       width: 8,
                                  //       height: 8,
                                  //       decoration: BoxDecoration(
                                  //       color: Colors.red,
                                  //       shape: BoxShape.circle,
                                  //       ),
                                  //       ),
                                  //       ),
                                  //       ),
                                  //       ],
                                  //       ),
                                  //       ),
                                  //       ),
                                  //       ),
                                  //       ],
                                  //       ),
                                  //       );
                                  //   },),
                                  // ),
                                  hSizedBox2,
                                  // Container(
                                  //   // margin: const EdgeInsets.all(16),
                                  //
                                  //     padding: const EdgeInsets.symmetric(vertical: 12),
                                  //     decoration: BoxDecoration(
                                  //       color: Colors.white,
                                  //       borderRadius: BorderRadius.circular(10),
                                  //       boxShadow: [
                                  //         BoxShadow(color: AppColors.shadow, blurRadius: 4)
                                  //       ],
                                  //     ),
                                  //     child: hasTodayEvents ?
                                  //     ListView.builder(itemCount: homedata.todayEventList?.length,
                                  //       shrinkWrap: true,
                                  //
                                  //       physics: NeverScrollableScrollPhysics(),
                                  //       itemBuilder: (context, index) {
                                  //         final event = homedata.todayEventList?[index];
                                  //         return Padding(
                                  //           padding: const EdgeInsets.symmetric(
                                  //               vertical: 12.0, horizontal: 16.0),
                                  //           child: Row(
                                  //             crossAxisAlignment: CrossAxisAlignment.center,
                                  //             mainAxisSize: MainAxisSize.min,
                                  //             children: [
                                  //               /// Time label
                                  //               // hSizedBox,
                                  //               SizedBox(
                                  //                 width: 60,
                                  //                 child: Text(
                                  //                   event?.time ?? "N/a",
                                  //                   style: TextStyle(
                                  //                     fontWeight: FontWeight.w500,
                                  //                     color: Colors.black87,
                                  //                   ),
                                  //                 ),
                                  //               ),
                                  //
                                  //               /// Event card
                                  //               Expanded(
                                  //                 child: Container(
                                  //                   padding: const EdgeInsets.all(12),
                                  //                   margin: const EdgeInsets.only(left: 8),
                                  //                   decoration: BoxDecoration(
                                  //                     color: Color(0xFFFFF1E8),
                                  //                     borderRadius: BorderRadius.circular(16),
                                  //                   ),
                                  //                   child: Row(
                                  //                     children: [
                                  //                       /// Event details
                                  //                       Expanded(
                                  //                         child: Column(
                                  //                           crossAxisAlignment:
                                  //                           CrossAxisAlignment.start,
                                  //                           children: [
                                  //                             Text(
                                  //                               event?.title ?? "N/a",
                                  //                               style: TextStyle(
                                  //                                 fontSize: 16,
                                  //                                 fontWeight: FontWeight.bold,
                                  //                                 color: Colors.black87,
                                  //                               ),
                                  //                             ),
                                  //                             const SizedBox(height: 4),
                                  //                             Text(
                                  //                               'Time ${event?.time}',
                                  //                               style: TextStyle(
                                  //                                 fontSize: 13,
                                  //                                 color: Colors.black54,
                                  //                               ),
                                  //                             ),
                                  //                           ],
                                  //                         ),
                                  //                       ),
                                  //
                                  //                       /// Red dot
                                  //                       Container(
                                  //                         width: 16,
                                  //                         height: 16,
                                  //                         decoration: BoxDecoration(
                                  //                           color: Colors.red.shade100,
                                  //                           shape: BoxShape.circle,
                                  //                         ),
                                  //                         child: Center(
                                  //                           child: Container(
                                  //                             width: 8,
                                  //                             height: 8,
                                  //                             decoration: BoxDecoration(
                                  //                               color: Colors.red,
                                  //                               shape: BoxShape.circle,
                                  //                             ),
                                  //                           ),
                                  //                         ),
                                  //                       ),
                                  //                     ],
                                  //                   ),
                                  //                 ),
                                  //               ),
                                  //             ],
                                  //           ),
                                  //         );
                                  //       },):Center(child: Text("No Event Found"),)
                                  //
                                  //
                                  // ),
                                  //  Registered Constituents
                                  BahamasTextWidget(
                                    text: "Registered Constituents",
                                    textAlign: TextAlign.left,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  hSizedBox1,
                                  Container(
                                    width: w,
                                    padding: EdgeInsets.only(
                                        left: 10,
                                        right: 10,
                                        top: 15,
                                        bottom: 30),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                            blurRadius: 4,
                                            color: AppColors.shadow)
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Total Registered Constituents",
                                              style: GoogleFonts.nunitoSans(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.blackBlue),
                                            ),
                                            Text(
                                              "${homedata?.totalConstituent ?? 0}",
                                              style: GoogleFonts.nunitoSans(
                                                  fontSize: 28,
                                                  fontWeight: FontWeight.w900,
                                                  color: AppColors.primary),
                                            )
                                          ],
                                        )),
                                        Container(
                                          height: 60,
                                          width: 60,
                                          padding: EdgeInsets.all(15),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(23),
                                            color: AppColors.secondaryLight,
                                          ),
                                          child: Image.asset(
                                              AppAssets.registeredUsers),
                                        )
                                      ],
                                    ),
                                  ),
                                  hSizedBox2,
                                  // Forums & Notifications
                                  BahamasTextWidget(
                                    text:getRoleStatus(),
                                    textAlign: TextAlign.left,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  hSizedBox1,
                                  Row(
                                    children: [
                                      if(role.contains("Forum Manager"))
                                      Expanded(
                                        child: InkWell(
                                          onTap: () {
                                            role.contains("Forum Manager")
                                                ? Navigator.pushNamed(context,
                                                    AppRoutes.accessForums)
                                                : Utils.toastMessage(
                                                    "You Are Not Authorised");
                                          },
                                          child: forumsNotifications(
                                              title: "Active Forums",
                                              numbers:
                                                  "${homedata.activeForum ?? 0}",
                                              image:
                                                  AppAssets.activeForumsIcon),
                                        ),
                                      ),
                                      if(role.contains("Forum Manager"))
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      if(role.contains("Message Access"))
                                      Expanded(
                                        child: InkWell(
                                          onTap: () {
                                            final dashboardProvider =
                                                Provider.of<DashboardProvider>(
                                                    context,
                                                    listen: false);
                                            role.contains('Message Access')
                                                ? dashboardProvider
                                                    .setSelectedIndex(2)
                                                : Utils.greentoastMessage(
                                                    "Login To Access Messages");
                                          },
                                          child: StreamBuilder(
                                            stream: chatProvider.getUserUnreadCountStream(userId),
                                            builder: (context, snapshot) {
                                              return forumsNotifications(
                                                  title: "Unread Messages",
                                                  numbers: "${snapshot.data ?? 0}",
                                                  // numbers:
                                                  //     "${chatProvider.totalUnreadMessages}",
                                                  image: AppAssets.messagesIcon);
                                            }
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  if(role.contains("Team Manager"))
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      hSizedBox2, // Manage MP Team
                                      BahamasTextWidget(
                                        text: "Manage MP Team",
                                        textAlign: TextAlign.left,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      hSizedBox1,

                                      GestureDetector(
                                        onTap: () {
                                          final dashboardProvider =
                                              Provider.of<DashboardProvider>(
                                                  context,
                                                  listen: false);
                                          role.contains("Team Manager")
                                              ? dashboardProvider
                                                  .setSelectedIndex(1)
                                              : Utils.greentoastMessage(
                                                  "Login to Access");
                                        },
                                        child: Container(
                                          width: w,
                                          padding: EdgeInsets.only(
                                              left: 15,
                                              right: 15,
                                              top: 15,
                                              bottom: 30),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                  blurRadius: 4,
                                                  color: AppColors.shadow)
                                            ],
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Total MP Team",
                                                    style: GoogleFonts.nunitoSans(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.w600,
                                                        color: AppColors.blackBlue),
                                                  ),
                                                  Text(
                                                    "${homedata.totalMPTeam ?? 0}",
                                                    style: GoogleFonts.nunitoSans(
                                                        fontSize: 28,
                                                        fontWeight: FontWeight.w900,
                                                        color: AppColors.primary),
                                                  )
                                                ],
                                              ),
                                              Container(
                                                height: 60,
                                                width: 60,
                                                padding: EdgeInsets.all(15),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: AppColors.secondaryLight,
                                                ),
                                                child: Image.asset(
                                                    AppAssets.mpTeamIcon),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  hSizedBox1,
                                  if(role.contains("Issue Manager"))
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [    BahamasTextWidget(
                                    text: "Last 2 Recent Reported",
                                    textAlign: TextAlign.left,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                    hSizedBox1,

                                    if (homedata.recentTwoReport?.isNotEmpty ??
                                        true)
                                      Column(
                                          children: homedata.recentTwoReport!
                                              .map(
                                                (e) => IssuesReportedWidget(
                                              status: e?.status ?? "N/a",
                                              title: e.title ?? "N/a",
                                              id: e.id ?? "N/a",
                                              issueId: e.titleid ?? "N/a",
                                              dateTime: changeDateFormatDHA(
                                                  e.dateReported),
                                            ),
                                          )
                                              .toList()),
                                    if (homedata.recentTwoReport?.isEmpty ?? true)
                                      SizedBox.shrink(),],),

                                  // ListView.builder(itemCount : homedata.recentTwoReport?.length,
                                  //   shrinkWrap: true,
                                  //   physics: NeverScrollableScrollPhysics(),
                                  //   itemBuilder: (context, index) {
                                  //     final report = homedata.recentTwoReport?[index];
                                  //     final formatedReportedDate = changeDateFormatDHA(report?.dateReported);
                                  //     return IssuesReportedWidget(status: report?.status ?? "N/a",
                                  //
                                  //       title: report?.title ?? "N/a",
                                  //       id: report?.id ?? "N/a",
                                  //       issueId: report?.titleid ?? "N/a",dateTime: formatedReportedDate,);
                                  //   },),
                                  // Container( padding: const EdgeInsets.symmetric(vertical: 12),
                                  //   decoration: BoxDecoration(
                                  //     color: Colors.white,
                                  //     borderRadius: BorderRadius.circular(10),
                                  //     boxShadow: [
                                  //       BoxShadow(color: AppColors.shadow, blurRadius: 4),
                                  //     ],
                                  //   ),
                                  //   child:   Center(child: BahamasTextWidget(text: "No Issue Report Found"),),
                                  // ),

                                  SizedBox(height: 100),
                                ],
                              ),
                            ),
                          ),
                        ),
                );
        }),
      ),
    );
  }

  Widget forumsNotifications(
      {required String title, required String numbers, required String image}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
      ),
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.secondaryLight,
            ),
            child: Image.asset(image),
          ),
          hSizedBox1,
          Text(
            title,
            style: GoogleFonts.nunitoSans(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.blackBlue),
          ),
          hSizedBox,
          Text(
            numbers,
            style: GoogleFonts.nunitoSans(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: AppColors.primary),
          )
        ],
      ),
    );
  }

  Widget reportedIssues() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 4, color: AppColors.shadow)],
      ),
      child: Row(
        children: [
          wSizedBox1,
          Icon(
            Icons.error,
            size: 30,
            color: AppColors.secondary,
          ),
          wSizedBox2,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text: "Issue ID# : BK0002212",
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                      decoration: BoxDecoration(
                        color: AppColors.yellow,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: BahamasTextWidget(
                        text: "Received",
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                  ],
                ),
                hSizedBox,
                BahamasTextWidget(
                  text: "Constituent Name",
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                hSizedBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      color: AppColors.grey,
                      size: 12,
                    ),
                    wSizedBox,
                    BahamasTextWidget(
                      text: "28 Feb, 2025 11:30 AM",
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
