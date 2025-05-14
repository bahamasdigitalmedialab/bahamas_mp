import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:bahamas_connect/modules/home/pages/profile_drawer.dart';
import 'package:bahamas_connect/modules/home/provider/dashboard_provider.dart';
import 'package:bahamas_connect/modules/home/widgets/horizontal_date_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                "",
                height: 50,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    AppAssets.user1,
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            title: Row(
              children: [
                BahamasTextWidget(
                  text: "Esther Howard",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 15,
                ),
                BahamasTextWidget(
                  text: "Bank location",
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            trailing: Container(
              width: 100,
              height: 18,
              child: Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      Navigator.pushNamed(context,AppRoutes.notificationScreen);
                    },
                    icon: Image.asset(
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
          ),
        ),
      ),
      body:
          Consumer<DashboardProvider>(builder: (context, homeProvider, child) {
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HorizontalDatePicker(),
                  hSizedBox2,
                  Container(
                    // margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: AppColors.shadow, blurRadius: 4)
                      ],
                    ),
                    child: Column(
                      children: homeProvider.events.map((event) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12.0, horizontal: 16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Time label
                              hSizedBox,
                              SizedBox(
                                width: 60,
                                child: Text(
                                  '${event.slot.hour.toString().padLeft(2, '0')}:${event.slot.minute.toString().padLeft(2, '0')}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),

                              /// Event card
                              Expanded(
                                child: Container(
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              event.title,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Time ${event.timeLabel}',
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
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  hSizedBox2,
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
                        left: 10, right: 10, top: 15, bottom: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(blurRadius: 4, color: AppColors.shadow)
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total Registered Constituents",
                              style: GoogleFonts.nunitoSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackBlue),
                            ),
                            Text(
                              "40,689",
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
                            borderRadius: BorderRadius.circular(23),
                            color: AppColors.secondaryLight,
                          ),
                          child: Image.asset(AppAssets.registeredUsers),
                        )
                      ],
                    ),
                  ),
                  hSizedBox2,
                  // Forums & Notifications
                  BahamasTextWidget(
                    text: "Forums & Notifications",
                    textAlign: TextAlign.left,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  hSizedBox1,
                  Row(
                    children: [
                      Expanded(
                        child: forumsNotifications(
                            title: "Active Forums",
                            numbers: "20",
                            image: AppAssets.activeForumsIcon),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Expanded(
                        child: forumsNotifications(
                            title: "Unread Messages",
                            numbers: "10",
                            image: AppAssets.messagesIcon),
                      ),
                    ],
                  ),
                  hSizedBox2, // Manage MP Team
                  BahamasTextWidget(
                    text: "Manage MP Team",
                    textAlign: TextAlign.left,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  hSizedBox1,
                  Container(
                    width: w,
                    padding: EdgeInsets.only(
                        left: 15, right: 15, top: 15, bottom: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(blurRadius: 4, color: AppColors.shadow)
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total MP Team",
                              style: GoogleFonts.nunitoSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackBlue),
                            ),
                            Text(
                              "40",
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
                            shape: BoxShape.circle,
                            color: AppColors.secondaryLight,
                          ),
                          child: Image.asset(AppAssets.mpTeamIcon),
                        )
                      ],
                    ),
                  ),
                  hSizedBox2, // Manage MP Team
                  BahamasTextWidget(
                    text: "Last 2 Recent Reported",
                    textAlign: TextAlign.left,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  hSizedBox1,
                  reportedIssues(),
                  hSizedBox2,
                  reportedIssues()
                ],
              ),
            )
          ],
        );
      }),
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
