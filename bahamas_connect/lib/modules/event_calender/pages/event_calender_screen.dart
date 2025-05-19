import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/generated/app_assets.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class EventCalenderScreen extends StatefulWidget {
  const EventCalenderScreen({super.key});

  @override
  State<EventCalenderScreen> createState() => _EventCalenderScreenState();
}

class _EventCalenderScreenState extends State<EventCalenderScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteFB,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              backgroundColor: AppColors.whiteFB,
              pinned: true,
              floating: true,
              elevation: 0,
              automaticallyImplyLeading: false,
              expandedHeight: 480,
              flexibleSpace: FlexibleSpaceBar(
                background: Column(
                  children: [
                    CommonAppbar(
                      title: "Calendar",
                      actions: InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.createNewEventScreen);
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 15),
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.add,
                            color: AppColors.blackBlue,
                          ),
                        ),
                      ),
                    ),
                    hSizedBox1,
                    Container(
                      margin: EdgeInsets.all(15),
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4)],
                      ),
                      child: TableCalendar(
                        focusedDay: DateTime.now(),
                        firstDay: DateTime(2020),
                        lastDay: DateTime(2030),
                        headerStyle: HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                          leftChevronIcon: Icon(Icons.arrow_back_ios, size: 14),
                          rightChevronIcon: Icon(Icons.arrow_forward_ios, size: 14),
                        ),
                        calendarStyle: CalendarStyle(
                          todayDecoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                          selectedDecoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                        ),
                        selectedDayPredicate: (day) => isSameDay(day, DateTime.now()),
                        onDaySelected: (selectedDay, focusedDay) {},
                      ),
                    ),
                  ],
                ),
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(55),
                child: Container(
                  color: AppColors.whiteFB,
                  child: TabBar(
                    controller: _tabController,
                    labelColor: AppColors.blackBlue,
                    unselectedLabelColor: AppColors.grey,
                    indicatorColor: AppColors.secondary,
                    tabs: const [
                      Tab(text: "Today's Event"),
                      Tab(text: "Upcoming"),
                      Tab(text: "Completed"),
                    ],
                  ),
                ),
              ),
            ),
          ];
        },
        body: TabBarView(controller: _tabController, children: [
          ListView(
            padding: EdgeInsets.all(16),
            children: [
              eventCard(
                title: "Event Name",
                address: "6391 Elgin St. Celina, Delaware 10299",
                description: "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere.",
                imageUrl: AppAssets.banner1,
                isLive: true,
              ),
              eventCard(
                title: "Event Name",
                address: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                description: "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere.",
                imageUrl: AppAssets.banner1,
                isLive: false,
              ),
            ],
          ),
          ListView(
            padding: EdgeInsets.all(16),
            children: [
              eventCard(
                title: "Event Name",
                address: "6391 Elgin St. Celina, Delaware 10299",
                description: "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere.",
                imageUrl: AppAssets.banner1,
                isLive: true,
              ),
              eventCard(
                title: "Event Name",
                address: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                description: "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere.",
                imageUrl: AppAssets.banner1,
                isLive: false,
              ),
            ],
          ),
          ListView(
            padding: EdgeInsets.all(16),
            children: [
              InkWell(
                onTap: (){
                  Navigator.pushNamed(context,AppRoutes.completedEventDetails);
                },
                child: eventCard(
                  title: "Event Name",
                  address: "6391 Elgin St. Celina, Delaware 10299",
                  description: "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere.",
                  imageUrl: AppAssets.banner1,
                  isCompleted: true,
                ),
              ),
              InkWell(
                onTap: (){
                  Navigator.pushNamed(context,AppRoutes.completedEventDetails);
                },
                child: eventCard(
                  title: "Event Name",
                  address: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                  description: "Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere.",
                  imageUrl: AppAssets.banner1,
                  isCompleted: true,
                ),
              ),
            ],
          )
        ]),
      ),
    );
  }

  Widget eventCard({
    required String title,
    required String address,
    required String description,
    required String imageUrl,
    bool? isLive = false,
    bool? isCompleted = false,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imageUrl,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: BahamasTextWidget(
                    textAlign: TextAlign.left,
                    text: 'General Event',
                    color: AppColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                bottom: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: List.generate(
                      6,
                      (index) => Container(
                        margin: EdgeInsets.only(right: 5),
                        width: 47,
                        height: 47,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: AppColors.white, width: 1),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Image.asset(
                            AppAssets.banner1,
                            width: 47,
                            height: 47,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          hSizedBox1,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 6),
                      BahamasTextWidget(
                        textAlign: TextAlign.left,
                        text: title,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 19, color: AppColors.grey),
                          SizedBox(width: 4),
                          Expanded(
                            child: BahamasTextWidget(
                              textAlign: TextAlign.left,
                              text: address,
                              fontSize: 12,
                              color: AppColors.blackBlue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                Image.asset(
                  AppAssets.gpsIcon,
                  height: 55,
                  width: 55,
                ),
              ],
            ),
          ),
          SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: BahamasTextWidget(
              textAlign: TextAlign.left,
              text: description,
              fontSize: 12,
              color: AppColors.grey,
            ),
          ),
          SizedBox(height: 10),
          if (!isCompleted!)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  if (isLive ?? false)
                    Expanded(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          BahamasButton(
                            height: 35,
                            buttonColor: AppColors.red,
                            radius: BorderRadius.circular(10),
                            fontWeight: FontWeight.w700,
                            textSize: 16,
                            width: MediaQuery.of(context).size.width,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.liveEventDetails,
                              );
                            },
                            buttonText: "Live Stream",
                          ),
                          Positioned(
                            right: 5,
                            top: 5,
                            child: Image.asset(
                              AppAssets.liveDotIcon,
                              height: 15,
                            ),
                          )
                        ],
                      ),
                    ),
                  if (isLive ?? false) SizedBox(width: 12),
                  Expanded(
                    child: BahamasButton(
                      height: 35,
                      buttonColor: !isLive! ? AppColors.primary : AppColors.white,
                      radius: BorderRadius.circular(10),
                      fontWeight: FontWeight.w700,
                      textSize: 16,
                      textColor: !isLive ? AppColors.white : AppColors.blackBlue,
                      width: MediaQuery.of(context).size.width,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              contentPadding: EdgeInsets.only(top: 10.h, left: 20.w, right: 20.w),
                              backgroundColor: AppColors.white,
                              content: SizedBox(
                                  height: 200.h,
                                  width: 300.w,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: 20,
                                          ),
                                          BahamasTextWidget(
                                            text: 'RSVP Requirement?',
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          InkWell(
                                              onTap: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Image.asset(AppAssets.iconClear, height: 35.w, width: 35.w, fit: BoxFit.fill)),
                                        ],
                                      ),
                                      SizedBox(height: 10.h),
                                      BahamasTextWidget(
                                        text: 'Do you required a RSVP',
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      SizedBox(height: 10.h),
                                      BahamasTextWidget(
                                        text: '(Yes / No)',
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      SizedBox(height: 30.h),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 45.w),
                                        child: BahamasButton(
                                          height: 40.h,
                                          textStyle: GoogleFonts.montserrat(fontSize: 14.sp, fontWeight: FontWeight.w700, color: AppColors.white),
                                          radius: BorderRadius.circular(50.r),
                                          onTap: () {},
                                          buttonText: 'Yes',
                                        ),
                                      ),
                                    ],
                                  )),
                            );
                          },
                        );
                      },
                      buttonText: "RSVP",
                    ),
                  ),
                ],
              ),
            ),
          if (isCompleted)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: BahamasButton(
                height: 35,
                buttonColor: AppColors.grey,
                radius: BorderRadius.circular(10),
                fontWeight: FontWeight.w700,
                textSize: 16,
                textColor: AppColors.white,
                width: MediaQuery.of(context).size.width,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.reviewPage,
                  );
                },
                buttonText: "Review",
              ),
            ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
