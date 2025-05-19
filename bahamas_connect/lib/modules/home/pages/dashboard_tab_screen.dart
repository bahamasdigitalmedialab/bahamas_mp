import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/home/pages/home_screen.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:bahamas_connect/modules/mp_team/pages/mp_team_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../massage/pages/massage_screen.dart';

class DashboardTabScreen extends StatefulWidget {
  const DashboardTabScreen({super.key});

  @override
  State<DashboardTabScreen> createState() => _DashboardTabScreenState();
}

class _DashboardTabScreenState extends State<DashboardTabScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {

    });
  }

  @override
  Widget build(BuildContext context) {
    ///Bottom Bar Screen List
    final List<Widget> widgetOptions = <Widget>[
      HomeScreen(),
      MPTeamScreen(),
      MassageScreen(),
    ];
    return Consumer<DashboardProvider>(builder: (context, provider, child) {
      return Scaffold(
        extendBody: true,
        bottomNavigationBar: Container(
          height: 100.h,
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
        body: widgetOptions[provider.selectedIndex],
      );
    });
  }
}
