import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/modules/my_profile/provider/profile_provider.dart';
import 'package:bahamas_connect/modules/notification/providers/notification_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../components/bahamas_button.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/my_profile/provider/my_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../main.dart';

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  @override
  Widget build(BuildContext context) {
    final roles = sp?.getStringList(LocalConfig.roles);
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            color: AppColors.white,
          ),
          margin: EdgeInsets.only(right: 30),
          padding: EdgeInsets.all(15),
          alignment: Alignment.centerLeft,
          height: MediaQuery.of(context).size.height,
          child: ListView(
            children: [
              Consumer<ProfileProvider>(
                builder: (context, profileProvider, child) {
                  final profile = profileProvider.profile?.data;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      hSizedBox4,
                      SizedBox(
                        height: 103,
                        width: 103,
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: AppColors.primary.withOpacity(0.3),
                                    width: 2),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: CachedNetworkImage(
                                  imageUrl: profile?.image ?? "",
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    height: 100,
                                    width: 100,
                                    color: Color(0xffEAF7FB),
                                    child: Icon(
                                      Icons.person,
                                      size: 50,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 4,
                              child: InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 15..w, vertical: 30.h),
                                        backgroundColor: AppColors.white,
                                        content: SizedBox(
                                          height: 130.h,
                                          child: Consumer<ProfileProvider>(
                                            builder: (BuildContext context,
                                                controller, Widget? child) {
                                              return Column(
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      controller.getImageCamera(
                                                          context);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      height: 55.h,
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                          color:
                                                              AppColors.primary,
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .greyD0D0)),
                                                      child: Center(
                                                        child:
                                                            BahamasTextWidget(
                                                                text: "Camera",
                                                                fontSize: 15.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: AppColors
                                                                    .white),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 20.h),
                                                  InkWell(
                                                    onTap: () {
                                                      controller
                                                          .getImageGallery(
                                                              context);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      height: 55.h,
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                          color:
                                                              AppColors.primary,
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .greyD0D0)),
                                                      child: Center(
                                                        child:
                                                            BahamasTextWidget(
                                                                text: "Gallery",
                                                                fontSize: 15.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: AppColors
                                                                    .white),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle),
                                  child: Icon(
                                    Icons.camera_alt_outlined,
                                    color: AppColors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      hSizedBox1,
                      BahamasTextWidget(
                        text: profile?.name ?? "N/a",
                        fontSize: 19,
                      ),
                      BahamasTextWidget(
                        text: profile?.email ?? "N/a",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
                      hSizedBox2,
                      profileTile(
                        title: "My Profile",
                        image: AppAssets.userProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                              context, AppRoutes.myProfileScreen);
                        },
                      ),
                      if(roles!.contains("Forum Manager"))
                      profileTile(
                        title: "Access Forums",
                        image: AppAssets.accessFourmsProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.accessForums,
                          );
                        },
                      ),
                      if(roles.contains("Bill Manager"))

                      profileTile(
                        title: "Access Bill Proposed",
                        image: AppAssets.accessFourmsProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.billProposalListScreen,
                          );
                        },
                      ),
                      if(roles.contains("Issue Manager"))

                      profileTile(
                        title: "Access Issues Reported",
                        image: AppAssets.issuesProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.issuesReported,
                          );
                        },
                      ),
                      if(roles.contains("Manage Events & Projects"))

                      profileTile(
                        title: "Calendar",
                        image: AppAssets.calendarProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.eventCalender,
                          );
                        },
                      ),
                      if(roles.contains("Message Access"))

                      profileTile(
                        title: "Blocked Accounts",
                        image: AppAssets.blockProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.blockedAccountsPage,
                          );
                        },
                      ),

                      if(roles.contains("Manage Polls & Surveys"))
                      profileTile(
                        title: "Polls & Surveys",
                        image: AppAssets.pollProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                              context, AppRoutes.pollsAndSurveysScreen);
                        },
                      ),
                      if(roles.contains("Access Analytics"))
                      profileTile(
                        title: "Access Analytics",
                        image: AppAssets.analyticsIcon,
                        onTap: () {
                          Navigator.pushNamed(
                              context, AppRoutes.accessAnalyticsScreen);
                        },
                      ),
                      if(roles.contains("Manage Policy Change"))
                      profileTile(
                        title: "Manage Policy Changes",
                        image: AppAssets.policyProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.managePolicyScreen,
                          );
                        },
                      ),
                      Consumer(
                        builder: (context, value, child) {
                          return profileTile(
                              title: "Notifications",
                              image: AppAssets.notificationIcon,
                              onTap: () {},
                              isNotification: true);
                        },
                      ),
                      profileTile(
                        title: "Terms & policies",
                        image: AppAssets.policyProfileIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.termsAndPoliciesScreen,
                          );
                        },
                      ),
                      profileTile(
                        title: "Change Password",
                        image: AppAssets.lockIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.changePasswordScreen,
                          );
                        },
                      ),
                      profileTile(
                        title: "Logout",
                        image: AppAssets.logoutIcon,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 10.h, horizontal: 10.w),
                                backgroundColor: AppColors.white,
                                content: SizedBox(
                                  height: 250.h,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(height: 30.h, width: 30.w),
                                          Image.asset(AppAssets.lockIcon,
                                              height: 100.w, width: 100.w),
                                          InkWell(
                                              onTap: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Image.asset(
                                                  AppAssets.iconClear,
                                                  height: 35.w,
                                                  width: 35.w,
                                                  fit: BoxFit.fill)),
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
                                        text: "Are you sure you want to Logout",
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.grey,
                                      ),
                                      SizedBox(height: 15.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 45.w),
                                        child: BahamasButton(
                                          height: 40.h,
                                          textStyle: GoogleFonts.montserrat(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.white),
                                          radius: BorderRadius.circular(50.r),
                                          onTap: () {
                                            sp?.putString(
                                                LocalConfig.token, "SignIn");
                                            sp?.putBool(
                                                LocalConfig.isRememberMeChecked, false);
                                            Navigator.of(context).pop();
                                            Navigator.pushNamedAndRemoveUntil(
                                                context,
                                                AppRoutes.signin,
                                                (route) => false);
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
                      ),
                    ],
                  );
                },
              ),
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     hSizedBox4,
              //     SizedBox(
              //       height: 103,
              //       width: 103,
              //       child: Stack(
              //         children: [
              //           Container(
              //             decoration: BoxDecoration(
              //               shape: BoxShape.circle,
              //               border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
              //             ),
              //             child: ClipRRect(
              //               borderRadius: BorderRadius.circular(100),
              //               child: Image.network(
              //                 "",
              //                 height: 100,
              //                 width: 100,
              //                 fit: BoxFit.cover,
              //                 errorBuilder: (context, error, stackTrace) {
              //                   return Image.asset(
              //                     AppAssets.user1,
              //                     height: 100,
              //                     width: 100,
              //                     fit: BoxFit.cover,
              //                   );
              //                 },
              //               ),
              //             ),
              //           ),
              //           // Positioned(
              //           //   right: 0,
              //           //   bottom: 4,
              //           //   child: Container(
              //           //     height: 30,
              //           //     width: 30,
              //           //     decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              //           //     child: Icon(
              //           //       Icons.camera_alt_outlined,
              //           //       color: AppColors.white,
              //           //       size: 20,
              //           //     ),
              //           //   ),
              //           // ),
              //         ],
              //       ),
              //     ),
              //     hSizedBox1,
              //     BahamasTextWidget(
              //       text: "Esther Howard",
              //       fontSize: 19,
              //     ),
              //     BahamasTextWidget(
              //       text: "esther.howard@gmail.com",
              //       fontSize: 14,
              //       fontWeight: FontWeight.w500,
              //       color: AppColors.grey,
              //     ),
              //     hSizedBox2,
              //     profileTile(
              //       title: "My Profile",
              //       image: AppAssets.userProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(context, AppRoutes.myProfileScreen);
              //       },
              //     ),
              //     profileTile(
              //       title: "Access Forums",
              //       image: AppAssets.accessFourmsProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(
              //           context,
              //           AppRoutes.accessForums,
              //         );
              //       },
              //     ),
              //     profileTile(
              //       title: "Access Issues Reported",
              //       image: AppAssets.issuesProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(
              //           context,
              //           AppRoutes.issuesReported,
              //         );
              //       },
              //     ),
              //     profileTile(
              //       title: "Calendar",
              //       image: AppAssets.calendarProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(
              //           context,
              //           AppRoutes.eventCalender,
              //         );
              //       },
              //     ),
              //     profileTile(
              //       title: "Polls & Surveys",
              //       image: AppAssets.pollProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(context, AppRoutes.pollsAndSurveysScreen);
              //       },
              //     ),
              //     profileTile(
              //       title: "Access Analytics",
              //       image: AppAssets.analyticsIcon,
              //       onTap: () {
              //         Navigator.pushNamed(context, AppRoutes.accessAnalyticsScreen);
              //       },
              //     ),
              //     profileTile(
              //       title: "Manage Policy Changes",
              //       image: AppAssets.policyProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(
              //           context,
              //           AppRoutes.managePolicyScreen,
              //         );
              //       },
              //     ),
              //     profileTile(title: "Notifications", image: AppAssets.notificationIcon, onTap: () {}, isNotification: true),
              //     profileTile(
              //       title: "About us",
              //       image: AppAssets.policyProfileIcon,
              //       onTap: () {
              //         Navigator.pushNamed(
              //           context,
              //           AppRoutes.termsAndPoliciesScreen,
              //         );
              //       },
              //     ),
              //     profileTile(
              //       title: "Change Password",
              //       image: AppAssets.lockIcon,
              //       onTap: () {
              //         Navigator.pushNamed(
              //           context,
              //           AppRoutes.changePasswordScreen,
              //         );
              //       },
              //     ),
              //     profileTile(
              //       title: "Logout",
              //       image: AppAssets.logoutIcon,
              //       onTap: () {
              //        Navigator.pushNamedAndRemoveUntil(context,AppRoutes.signin,(route) => false);
              //       },
              //     ),
              //   ],
              // ),
            ],
          ),
        )
      ],
    );
  }

  Widget profileTile(
      {required String title,
      required String image,
      required VoidCallback onTap,
      bool? isNotification}) {
    final notiValue = sp?.getBool(LocalConfig.notiOnOff);

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 2, vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4)],
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Image.asset(
                    image,
                    height: 24,
                    color: AppColors.primary,
                  ),
                  wSizedBox1,
                  BahamasTextWidget(
                    text: title,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            isNotification == true
                ? SizedBox(
                    height: 30.h,
                    width: 40.w,
                    child: FittedBox(
                        fit: BoxFit.fill,
                        child: Consumer<NotificationProvider>(
                          builder: (BuildContext context, notificationProvider,
                              Widget? child) {
                            return Switch(
                                activeTrackColor: AppColors.primary,
                                overlayColor:
                                    WidgetStateProperty.all(AppColors.primary),
                                inactiveTrackColor:
                                    AppColors.primary.withOpacity(.2),
                                trackOutlineColor:
                                    WidgetStateProperty.all(AppColors.primary),
                                inactiveThumbColor: AppColors.primary,
                                value: notiValue ?? true,
                                onChanged: (value) {
                                  notificationProvider.turnOnOff();
                                  notificationProvider
                                      .updateNotification(value);
                                });
                          },
                        )),
                  )
                : SizedBox(
                    height: 30.h,
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 20,
                      color: AppColors.black,
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
