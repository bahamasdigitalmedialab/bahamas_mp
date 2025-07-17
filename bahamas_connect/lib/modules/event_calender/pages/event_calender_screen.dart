import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/event_calender/provider/calender_provider.dart';
import 'package:bahamas_connect/modules/event_calender/provider/event_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/utils/utils.dart';

class EventCalenderScreen extends StatefulWidget {
  const EventCalenderScreen({super.key});

  @override
  State<EventCalenderScreen> createState() => _EventCalenderScreenState();
}

class _EventCalenderScreenState extends State<EventCalenderScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    final date = changeDateYMD(DateTime.now().toString());
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final eventProvider = Provider.of<EventProvider>(context, listen: false);
      await eventProvider.fetchEventByDate(date);
      await eventProvider.fetchUpEventByDate(date);
      await eventProvider.fetchCompletedEvent();
      await eventProvider.fetchUpcomingEvent();
    });
    super.initState();
  }

  DateTime selected = DateTime.now();
  @override
  Widget build(BuildContext context) {
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    final date = changeDateYMD(DateTime.now().toString());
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
                        onTap: () async {
                          await Navigator.pushNamed(
                                  context, AppRoutes.createNewEventScreen)
                              .then((value) async {
                            await eventProvider.fetchEventByDate(date);
                            await eventProvider.fetchCompletedEvent();
                            await eventProvider.fetchUpcomingEvent();
                          });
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
                        boxShadow: [
                          BoxShadow(color: AppColors.shadow, blurRadius: 4)
                        ],),
                      child: Consumer<CalenderProvider>(
                        builder: (context, calenderProvider, child) {
                          return RefreshIndicator(
                            onRefresh: () async {
                              await eventProvider.fetchEventByDate(date);
                              await eventProvider.fetchCompletedEvent();
                              await eventProvider.fetchUpcomingEvent();
                            },
                            child: TableCalendar(
                              focusedDay: calenderProvider.selectedDate,
                              firstDay: DateTime(2020),
                              lastDay: DateTime(2030),
                              headerStyle: HeaderStyle(
                                formatButtonVisible: false,
                                titleCentered: true,
                                leftChevronIcon:
                                    Icon(Icons.arrow_back_ios, size: 14),
                                rightChevronIcon:
                                    Icon(Icons.arrow_forward_ios, size: 14),
                              ),
                              calendarStyle: CalendarStyle(
                                todayDecoration: BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle),
                                selectedDecoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    shape: BoxShape.circle),
                              ),
                              selectedDayPredicate: (day) =>
                                  isSameDay(day, calenderProvider.selectedDate),
                              onDaySelected: (selectedDay, focusedDay) {
                                log(" selected Date = ${changeDateYMD(selectedDay.toString())}");
                                calenderProvider.setDate(selectedDay);
                                eventProvider.fetchUpEventByDate(
                                    changeDateYMD(selectedDay.toString()));
                              },
                            ),
                          );
                        },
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
        body: Consumer<EventProvider>(
          builder: (context, eventProvider, child) {
            final eventProvider = context.watch<EventProvider>();
            final eventListData =
                eventProvider.eventListModel?.data.list.docs ?? [];
            final completedEventList =
                eventProvider.completedEventList?.data.list.docs ?? [];
            // final upcomingEventList =
            //     eventProvider.upcomingEventList?.data.list.docs ?? [];
            final upcomingEventList =
                eventProvider.upEventListModel?.data.list.docs ?? [];
            // log('${eventListData.length} <== data log');
            return TabBarView(

                controller: _tabController, children: [
              eventListData.isEmpty
                  ? Center(child: Text("No Event Found"))
                  : ListView.builder(
                physics: NeverScrollableScrollPhysics(),

                      itemCount: eventListData.length,
                      itemBuilder: (context, index) {
                        final eventData = eventListData[index];
                        // log('${eventData.id} <== data log');
                        return eventCard(
                          id: eventData.id,
                          title: eventData.title ?? "N/a",
                          address: eventData.venue,
                          lat: eventData.lat,
                          lang: eventData.lang,
                          description: eventData.description,
                          imageUrl: eventData.image?.isEmpty ?? true
                              ? null
                              : eventData.image?.first,
                          eventType: eventData.category?.name ?? "MP’s Public Appearance",
                          isCompleted: eventData.status == "Completed" ? true : false,

                          isRsvp: eventData.isRsvp, //? true : false
                          isLive: eventData.isLive,
                        );
                      },
                    ),
              upcomingEventList.isEmpty
                  ? Center(
                      child: Text("No Upcoming Event Found"),
                    )
                  : ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                      itemCount: upcomingEventList.length,
                      itemBuilder: (context, index) {
                        final eventData = upcomingEventList[index];
                        // log('${eventData.id} <== data log');
                        return eventCard(
                            id: eventData.id,
                            title: eventData.title,
                            address: eventData.venue,
                            description: eventData.description,
                            lat: eventData.lat,
                            lang: eventData.lang,
                            imageUrl: eventData.image != null
                                ? eventData.image?.first
                                : "N/a",
                            eventType: eventData.category?.name ?? "MP’s Public Appearance",
                            isCompleted: eventData.status == "Completed" ? true : false,
                            isRsvp: eventData.isRsvp, //? true : false,
                            isLive: eventData.isLive
                            // isLive: eventData.isLive
                            // isLive: eventData.i,
                            );
                      },
                    ),
              completedEventList.isEmpty
                  ? Center(
                      child: Text("No Completed Event Found"),
                    )
                  : ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                      itemCount: completedEventList.length,
                      itemBuilder: (context, index) {
                        final eventData = completedEventList[index];
                        return eventCard(
                          id: eventData.id,
                          title: eventData.title ?? "N/a",
                          address: eventData.venue ?? "N/a",
                          description: eventData.description,
                          isCompleted: true,
                          lat: eventData.lat,
                          lang: eventData.lang,
                          imageUrl: eventData.image?.isEmpty ?? true
                              ? "N/a"
                              : eventData.image?.firstOrNull,
                          // eventType: "MP’s Public Appearance",
                          eventType: eventData.category?.name ?? "",
                          isRsvp: eventData.isRsvp,
                          isLive: eventData.isLive,
                        );
                      },
                    ),
            ]);
          },
        ),
      ),
    );
  }

  Widget eventCard({
    required String title,
    String id = "",
    required String address,
    required String description,
    required String? imageUrl,
    dynamic lat,
    dynamic lang,
    bool? isRsvp = false,
    bool? isLive = false,
    String eventType = "",
    bool isCompleted = false,
  }) {
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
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
          InkWell(
            onTap: () {
              isCompleted
                  ? Navigator.pushNamed(
                      context, AppRoutes.completedEventDetails, arguments: {
                      "eventId": id,
                    })
                  : Navigator.pushNamed(context, AppRoutes.liveEventDetails,
                      arguments: {
                          "eventId": id,
                        });
            },
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    placeholder: (context, url) =>
                        Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) {
                      return Icon(Icons.image);
                    },
                    imageUrl: imageUrl ?? "",
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
               eventType.isEmpty ? SizedBox.shrink() : Positioned(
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
                      text: eventType,
                      color: AppColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Positioned(
                //   bottom: 5,
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                //     child: Row(
                //       children: List.generate(
                //         6,
                //         (index) => Container(
                //           margin: EdgeInsets.only(right: 5),
                //           width: 47,
                //           height: 47,
                //           decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(5),
                //             border: Border.all(color: AppColors.white, width: 1),
                //           ),
                //           child: ClipRRect(
                //             borderRadius: BorderRadius.circular(5),
                //             child: Image.asset(
                //               AppAssets.banner1,
                //               width: 47,
                //               height: 47,
                //               fit: BoxFit.cover,
                //             ),
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // )
              ],
            ),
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
                          Icon(Icons.location_on_outlined,
                              size: 19, color: AppColors.grey),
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
                InkWell(
                  onTap: () {
                    log("this is lat and long $lat and $lang");
                    if(lat == null && lang == null){
                      Utils.toastMessage("Cordinates Not Found");
                    }
                    else{
                      eventProvider.openMapLocation(lat, lang);
                    }
                  },
                  child: Image.asset(
                    AppAssets.gpsIcon,
                    height: 55,
                    width: 55,
                  ),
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
          if (!isCompleted)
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
                              eventProvider.joinLiveEvent(id);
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
                  if (isRsvp ?? false) SizedBox(width: 12),
                  if (isRsvp ?? false)

                  Expanded(
                    child: BahamasButton(
                      height: 35,
                      buttonColor:
                          !isLive! ? AppColors.primary : AppColors.white,
                      radius: BorderRadius.circular(10),
                      fontWeight: FontWeight.w700,
                      textSize: 16,
                      textColor:
                          !isLive ? AppColors.white : AppColors.blackBlue,
                      width: MediaQuery.of(context).size.width,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              contentPadding: EdgeInsets.only(
                                  top: 10.h, left: 20.w, right: 20.w),
                              backgroundColor: AppColors.white,
                              content: SizedBox(
                                  height: 200.h,
                                  width: 300.w,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                              child: Image.asset(
                                                  AppAssets.iconClear,
                                                  height: 35.w,
                                                  width: 35.w,
                                                  fit: BoxFit.fill)),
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
                                      Consumer<EventProvider>(
                                        builder:
                                            (context, eventProvider, child) {
                                          return SizedBox(
                                            width: 300.h,
                                            child: eventProvider.isLoading
                                                ? Center(
                                                    child: SizedBox(
                                                        height: 25,
                                                        width: 25,
                                                        child:
                                                            CircularProgressIndicator()))
                                                : Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: [
                                                      BahamasButton(
                                                        height: 40.h,
                                                        width: 100.h,
                                                        textStyle: GoogleFonts
                                                            .montserrat(
                                                                fontSize: 14.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: AppColors
                                                                    .white),
                                                        radius: BorderRadius
                                                            .circular(50.r),
                                                        onTap: () {
                                                          eventProvider
                                                              .submitRsvp(
                                                                  'Yes', id);
                                                        },
                                                        buttonText: 'Yes',
                                                      ),
                                                      BahamasButton(
                                                        height: 40.h,
                                                        width: 100.h,
                                                        textStyle: GoogleFonts
                                                            .montserrat(
                                                                fontSize: 14.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: AppColors
                                                                    .white),
                                                        radius: BorderRadius
                                                            .circular(50.r),
                                                        onTap: () {
                                                          eventProvider
                                                              .submitRsvp(
                                                                  'No', id);
                                                        },
                                                        buttonText: 'No',
                                                      ),
                                                    ],
                                                  ),
                                          );
                                        },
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
                  Navigator.pushNamed(context, AppRoutes.reviewPage,
                      arguments: {
                        "eventId": id,
                      });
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
