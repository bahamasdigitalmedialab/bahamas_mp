import 'dart:developer';

import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/home/pages/home_screen.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:bahamas_connect/modules/mp_team/pages/mp_team_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_date_time_formatter.dart';
import '../../massage/pages/massage_screen.dart';
import '../../my_profile/provider/profile_provider.dart';
import '../provider/home_provider.dart';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart' as currentLocation;
import '../../../main.dart';
import '../../notification/providers/notification_provider.dart';

class DashboardTabScreen extends StatefulWidget {
  const DashboardTabScreen({super.key});
  @override
  State<DashboardTabScreen> createState() => _DashboardTabScreenState();
}
class _DashboardTabScreenState extends State<DashboardTabScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Future<void> location() async {
    bool serviceEnabled;
    currentLocation.PermissionStatus permissionGranted;
    currentLocation.LocationData locationData;
    serviceEnabled = await currentLocation.Location().serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled =
          await currentLocation.Location().requestService();
      if (!serviceEnabled) {
        return;
      }
    }
    permissionGranted =
        await currentLocation.Location().hasPermission();
    if (permissionGranted == currentLocation.PermissionStatus.denied) {
      permissionGranted =
          await currentLocation.Location().requestPermission();
      if (permissionGranted !=
          currentLocation.PermissionStatus.granted) {
        return;
      }
    }
    locationData = await currentLocation.Location().getLocation();
    var place =
    locationData.latitude == null || locationData.longitude == null
        ? []
        : await placemarkFromCoordinates(
        locationData.latitude!, locationData.longitude!);
    setState(() {
      userLocation = place.isEmpty
          ? 'N/a'
          : '${place.first.locality!}, ${place.first.country!}';
    });
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //
    // });
  }

  // Future<void> authenticate() async {
  //   log("dashboard Opened");
  //   final prefs = await SharedPreferences.getInstance();
  //   final biometricHelper = BiometricHelper();
  //   final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
  //   log('is biometric available ==> $isBiomatric and can auth ${biometricHelper.canAuthenticate()}');
  //   if (await biometricHelper.canAuthenticate()) {
  //     await biometricHelper.authenticate().then(
  //       (value) async {
  //         if (value == false) {
  //           Navigator.pushNamedAndRemoveUntil(
  //             context,
  //             AppRoutes.signin,
  //             (route) => false,
  //           );
  //         } else {
  //           bool serviceEnabled;
  //           currentLocation.PermissionStatus permissionGranted;
  //           currentLocation.LocationData locationData;
  //
  //           serviceEnabled = await currentLocation.Location().serviceEnabled();
  //           if (!serviceEnabled) {
  //             serviceEnabled =
  //                 await currentLocation.Location().requestService();
  //             if (!serviceEnabled) {
  //               return;
  //             }
  //           }
  //
  //           permissionGranted =
  //               await currentLocation.Location().hasPermission();
  //           if (permissionGranted == currentLocation.PermissionStatus.denied) {
  //             permissionGranted =
  //                 await currentLocation.Location().requestPermission();
  //             if (permissionGranted !=
  //                 currentLocation.PermissionStatus.granted) {
  //               return;
  //             }
  //           }
  //
  //           locationData = await currentLocation.Location().getLocation();
  //           var place =
  //               locationData.latitude == null || locationData.longitude == null
  //                   ? []
  //                   : await placemarkFromCoordinates(
  //                       locationData.latitude!, locationData.longitude!);
  //           setState(() {
  //             userLocation = place.isEmpty
  //                 ? 'N/a'
  //                 : '${place.first.locality!}, ${place.first.country!}';
  //           });
  //           WidgetsBinding.instance.addPostFrameCallback((_) async {
  //             final provider =
  //                 Provider.of<NotificationProvider>(context, listen: false);
  //             provider.fetchNotifications();
  //           });
  //         }
  //       },
  //     );
  //   } else {
  //     return null;
  //   }
  // }
  String userLocation = '';
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
    Future.wait([location()]);
      final profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      final homeProvider = Provider.of<HomeProvider>(context, listen: false);
      // final String date = "2025-05-20";
      final DateTime date = DateTime.now();
      final formatedDate = DateTime.parse(date.toString()).toString();
      final date1 = changeDateYMD(formatedDate);
      homeProvider.dateSelected = date1;
    var role = sp?.getStringList(LocalConfig.roles);
    final provider =  Provider.of<NotificationProvider>(context, listen: false);
log("these are Users Roles $role");
    provider.fetchNotifications();

    // if( role!.contains("Manage Notifications")){
    //   provider.fetchNotifications();
    // }
      await homeProvider.fetchHome(
        context,
      );
      await profileProvider.fetchProfile();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ///Bottom Bar Screen List
    final List<Widget> widgetOptions = <Widget>[
// Center(child: Text("data"),),

      HomeScreen(
        location: userLocation,
      ),

      MPTeamScreen(),
      MessageScreen(),
    ];
    return Consumer<DashboardProvider>(builder: (context, provider, child) {
      return Scaffold(
        extendBody: true,
        bottomNavigationBar: Container(
          // height: 100.h,
          margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(width: 1, color: AppColors.grey.withOpacity(0.3)),
            ),
          ),
          child: BottomNavigationBar(
            backgroundColor: AppColors.white,
            elevation: 0,
            iconSize: 30,
            type: BottomNavigationBarType.fixed,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    hSizedBox,
                    ImageIcon(AssetImage(AppAssets.homeIcon),
                        color: provider.selectedIndex == 0
                            ? AppColors.primary
                            : AppColors.grey),
                    // Transform.translate(
                    //   offset: Offset(0, 50),
                    //   child: Container(
                    //     width: 90.w,
                    //     height: 4,
                    //     color: provider.selectedIndex == 0
                    //         ? AppColors.primary
                    //         : AppColors.transparent,
                    //   ),
                    // )
                  ],
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    hSizedBox,
                    ImageIcon(AssetImage(AppAssets.teamIcon),
                        color: provider.selectedIndex == 1
                            ? AppColors.primary
                            : AppColors.grey),
                    // Transform.translate(
                    //   offset: Offset(0, 50),
                    //   child: Container(
                    //     width: 90.w,
                    //     height: 4,
                    //     color: provider.selectedIndex == 1
                    //         ? AppColors.primary
                    //         : AppColors.transparent,
                    //   ),
                    // )
                  ],
                ),
                label: 'MP Team',
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    hSizedBox,
                    ImageIcon(AssetImage(AppAssets.messageIcon),
                        size: 30,
                        color: provider.selectedIndex == 2
                            ? AppColors.primary
                            : AppColors.grey),
                    // Transform.translate(
                    //   offset: Offset(0, 50),
                    //   child: Container(
                    //     width: 90.w,
                    //     height: 4,
                    //     color: provider.selectedIndex == 2
                    //         ? AppColors.primary
                    //         : AppColors.transparent,
                    //   ),
                    // )
                  ],
                ),
                label: 'Messages',
              ),
            ],
            currentIndex: provider.selectedIndex,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.grey,
            selectedLabelStyle: GoogleFonts.montserrat(
                fontWeight: FontWeight.w700, fontSize: 12),
            unselectedLabelStyle: GoogleFonts.montserrat(
                fontWeight: FontWeight.w700, fontSize: 12),
            onTap: provider.onItemTapped,
          ),
        ),
        body: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          child: widgetOptions[provider.selectedIndex],
        ),
      );
    });
  }
}
