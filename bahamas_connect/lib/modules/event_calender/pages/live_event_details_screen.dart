import 'dart:developer';

import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/utils/app_assets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';

import '../provider/event_provider.dart';

class LiveEventDetailsScreen extends StatefulWidget {
  final String eventId;
  const LiveEventDetailsScreen({super.key, required this.eventId});

  @override
  State<LiveEventDetailsScreen> createState() => _LiveEventDetailsScreenState();
}

class _LiveEventDetailsScreenState extends State<LiveEventDetailsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final eventProvider = Provider.of<EventProvider>(context, listen: false);
      eventProvider.fetchEventDetail(widget.eventId);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "General Event Details"),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final eventDetail = eventProvider.eventDetailModel?.data?.event;
          log("this is images length ==> ${eventDetail?.image.length}");
          return eventProvider.isLoading ? Center(child: CircularProgressIndicator(),):
          eventDetail != null ?
          ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
                            errorWidget: (context, url, error) => Center(child: Icon(Icons.error),),
                            imageUrl: eventDetail.image.isNotEmpty ?eventDetail.image.first : "",
                            height: 170,
                            width: double.infinity,
                            fit: BoxFit.cover,)
                        ),
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                              child: Row(
                              children: List.generate(
                                eventDetail.image.length,
                                    (index) => Container(
                                  margin: EdgeInsets.only(right: 5),
                                  width: 47,
                                  height: 47,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                        color: AppColors.white, width: 1),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: Image.network(
                                      eventDetail.image[index],
                                      width: 47,
                                      height: 47,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Positioned(
                        //   bottom: 5,
                        //   child: Padding(
                        //     padding: const EdgeInsets.symmetric(
                        //         horizontal: 12, vertical: 8),
                        //       child: Row(
                        //       children: List.generate(
                        //         6,
                        //             (index) => Container(
                        //           margin: EdgeInsets.only(right: 5),
                        //           width: 47,
                        //           height: 47,
                        //           decoration: BoxDecoration(
                        //             borderRadius: BorderRadius.circular(5),
                        //             border: Border.all(
                        //                 color: AppColors.white, width: 1),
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
                    hSizedBox,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 6),
                              BahamasTextWidget(
                                textAlign: TextAlign.left,
                                text:eventDetail.title ?? "N/a",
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
                                      text: eventDetail.venue ?? "N/a",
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
                    SizedBox(height: 6),
                    BahamasTextWidget(
                      textAlign: TextAlign.left,
                      text:
                      eventDetail.description ?? "N/a",
                      fontSize: 12,
                      color: AppColors.grey,
                    ),
                    hSizedBox1,
                    Divider(
                      color: AppColors.divider,
                    ),
                    hSizedBox1,
                    BahamasTextWidget(
                      textAlign: TextAlign.left,
                      text: "Attendees",
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    hSizedBox1,
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: eventDetail.attendees.isEmpty ?Center(child: Text("No Attendees For This Event"),) :
                      ListView.builder(
                        itemCount: eventDetail.attendees.length,
                        itemBuilder: (context, index) {
                        return attendeesWidget();
                      },),
                    ),
                    hSizedBox2,
                    BahamasButton(
                      height: 55,
                      buttonColor: AppColors.red,
                      radius: BorderRadius.circular(100),
                      fontWeight: FontWeight.w700,
                      width: MediaQuery.of(context).size.width,
                      onTap: () {},
                      prefixIcon: Image.asset(
                        AppAssets.liveDotIcon,
                        height: 18,
                      ),
                      buttonText: "Join Live Stream",
                    ),
                    hSizedBox2,
                    BahamasButton(
                      height: 55,
                      buttonColor: AppColors.transparent,
                      radius: BorderRadius.circular(10),
                      fontWeight: FontWeight.w700,
                      textSize: 16,
                      borderColor: AppColors.blackBlue,
                      width: MediaQuery.of(context).size.width,
                      onTap: () {},
                      prefixIcon: Icon(
                        Icons.file_download_outlined,
                        color: AppColors.blackBlue,
                      ),
                      textColor: AppColors.blackBlue,
                      buttonText: "Download RSVP List",
                    ),
                    hSizedBox1,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BahamasTextWidget(
                          text: "Download the RSVP list in Excel format.",
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ) : Center(child: Text("Event Data Not Found"),);
        },

      ),
    );
  }

  Widget attendeesWidget() {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image.network(
          "",
          height: 45,
          width: 45,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              height: 45,
              width: 45,
              AppAssets.user1,
              fit: BoxFit.cover,
            );
          },
        ),
      ),
      title: Row(
        children: [
          BahamasTextWidget(
            text: "Esther Howard",
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      subtitle: Row(
        children: [
          BahamasTextWidget(
            text: "Parliament Manager",
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.grey,
          ),
        ],
      ),
      trailing: Icon(
        Icons.check_circle,
        color: AppColors.secondary,
      ),
    );
  }
}
