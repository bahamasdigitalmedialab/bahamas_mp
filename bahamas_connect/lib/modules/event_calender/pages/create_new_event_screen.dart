import 'dart:developer';
import 'dart:io';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_dropdown.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/modules/event_calender/provider/event_provider.dart';
import 'package:bahamas_connect/modules/my_profile/provider/my_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/utils.dart';
import '../datePickerWidget.dart';

class CreateNewEventScreen extends StatefulWidget {
  const CreateNewEventScreen({super.key});

  @override
  State<CreateNewEventScreen> createState() => _CreateNewEventScreenState();
}

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

class _CreateNewEventScreenState extends State<CreateNewEventScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (_) async {
        final eventProvider =
            Provider.of<EventProvider>(context, listen: false);
        await eventProvider.fetchCategoryList();
        // eventProvider.startEndDateTime == "";
        eventProvider.clearFormData();
      },
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKeyEvent = GlobalKey<FormState>();
String isLive = "No";
    return Scaffold(
      appBar: CommonAppbar(title: 'Create new event'),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Form(
                autovalidateMode: AutovalidateMode.disabled,
                key: formKeyEvent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BahamasTextWidget(
                        text: "Select Category",
                        color: AppColors.blackBlue,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                    SizedBox(height: 10.h),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.4),
                            blurRadius: 4,
                            offset: Offset(0, 0),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: DropdownButton(
                          hint: eventProvider.category.isEmpty
                              ? Text('Select category')
                              : Text(eventProvider.category),
                          isExpanded: true,

                          underline: SizedBox(),

                          // value: eventProvider.category.isEmpty ? "Select Category": eventProvider.category,
                          // value: eventProvider.category,
                          icon: Icon(Icons.keyboard_arrow_down_outlined,
                              color: AppColors.blackBlue, size: 27.r),
                          items: eventProvider.categoryNames.map((item) {
                            return DropdownMenuItem(
                                value: item,
                                child: Text(
                                  item.toString(),
                                  style: GoogleFonts.montserrat(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.blackBlue),
                                ));
                          }).toList(),
                          onChanged: (value) {
                            // final selected = eventProvider.categories
                            //     .firstWhere((c) => c.name == value);
                            eventProvider.changeCategory(
                                (value ?? "").toString(),
                                eventProvider.categoryIds[eventProvider
                                    .categoryNames
                                    .indexOf((value ?? "").toString())]);
                            log("this is selected Category ==> ${eventProvider.category}");
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    BahamasTextFormField(
                      autoValidateMode: AutovalidateMode.disabled,
                      controller: eventProvider.eventTitleController,
                      label: "Event Title",
                      hintText: "Enter Event Title",
                    ),
                    SizedBox(height: 10.h),
// BahamasDropDown(
//     label: BahamasTextWidget(text: "Is Event Live",   fontSize: 14,
//     fontWeight: FontWeight.w600,
//     color: AppColors.blackBlue,),
//     initialItem: "Yes",
//     hintText: "Select Your Option",
//     items: ["Yes", "No"], onChanged: (p0) {
//
//                     // isLive = p0!;
                    ////// Live Event --> Is Live
                    // Row(mainAxisAlignment: MainAxisAlignment.start,
                    //   children: [
                    //     Checkbox(
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(4.0),
                    //       ),
                    //       side: BorderSide(
                    //         color: Color(0XFFE07819),
                    //         width: 1.5,
                    //       ),
                    //       activeColor: Color(0XFFE07819),
                    //       value: eventProvider.isLive,
                    //       onChanged: (bool? value) {
                    //         eventProvider.setIsLive();
                    //       },
                    //       materialTapTargetSize:
                    //       MaterialTapTargetSize.shrinkWrap,
                    //     ),
                    //     Expanded(
                    //       child: RichText(
                    //           text: TextSpan(children: [
                    //             TextSpan(
                    //                 text: "Is Event Live",
                    //                 style: GoogleFonts.cairo(
                    //                     fontSize: 16,
                    //                     fontWeight: FontWeight.w400,
                    //                     color: AppColors.black,
                    //                     height: 1.5)),
                    //           ])),
                    //     ),
                    //   ],
                    // ),
                    // if(eventProvider.isLive)
                    //   BahamasTextFormField(label: "Live Link",
                    //   controller: eventProvider.liveLinkController,
                    //   hintText: "Enter Facebook Or Youtube Live Url"
                    //   ),
//                     },),////// Live Event --> Is Live

                    if(!eventProvider.isLive)
                     /// Place or Venue
                    BahamasTextFormField(
                      readOnly: true,
                      autoValidateMode: AutovalidateMode.disabled,
                      controller: eventProvider.venueController,
                      label: "Place or Venue",
                      hintText: eventProvider.venue.isNotEmpty
                          ? eventProvider.venue
                          : "Enter place or venue",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Select Date And Time";
                        }

                        return null;
                      },
                      suffixIcon: InkWell(
                        onTap: () async {
                          Navigator.pushNamed(
                              context, AppRoutes.locationPickerScreen);
                          // final venue = await showLocationPicker(context);
                          // if (venue != null && venue.isNotEmpty) {
                          //   eventProvider.setVenue(venue);
                          //
                          // }
                        },
                        child: Padding(
                          padding: EdgeInsets.all(11.r),
                          child: Image.asset(AppAssets.iconLocation,
                              width: 24.w, height: 24.w),
                        ),
                      ),
                    ),
                    /// Date & Time
                    BahamasTextFormField(
                      autoValidateMode: AutovalidateMode.disabled,
                      controller: eventProvider.eventDateController,
                      readOnly: true,
                      label: "Date & Time (Start to Stop)",
                      hintText:
                      // eventProvider.eventDate.isNotEmpty
                      //     ? eventProvider.eventDate
                      //     :
                      "Enter date & time",
                      suffixIcon: InkWell(
                        onTap: () async {
                          print("clicked");
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Select Date & Time Range'),
                              content: DateAndTimeRangePicker(
                                onSelected: (date, start, end) {
                                  eventProvider.setStartEndDate(date.toString(),start, end );
                                  log("this is selected Date : $date $start $end");
                                  Navigator.of(context).pop(); // Close dialog
                                  // onSelected(date, start, end);
                                },
                              ),
                            ),
                          );
                          // final List<DateTime>? dateTime =
                          //     await showOmniDateTimeRangePicker(
                          //
                          //       startFirstDate: DateTime.now(),
                          //                                         startInitialDate: DateTime.now(),
                          //
                          //                                         context: context);
                          // final DateTime? startDateTime = dateTime?.first;
                          // String onlyDate =
                          //     "${startDateTime?.year.toString().padLeft(4, '0')}-${startDateTime?.month.toString().padLeft(2, '0')}-${startDateTime?.day.toString().padLeft(2, '0')}";
                          // TimeOfDay timeOfDay =
                          //     TimeOfDay.fromDateTime(startDateTime!);
                          // String onlyTime = timeOfDay.format(
                          //     context); // This respects locale (e.g., 12:35 PM)
                          //
                          // eventProvider.setStartEndDate(
                          //     "${changeDateFormatDHA(dateTime!.first.toString())} - ${changeDateFormatDHA(dateTime.last.toString())}",
                          //     onlyTime,
                          //     onlyDate);
                        },
                        child: Padding(
                          padding: EdgeInsets.all(11.r),
                          child: Image.asset(AppAssets.calendarProfileIcon,
                              width: 24.w, height: 24.w),
                        ),
                      ),
                    ),
                    /// Event Description
                    BahamasTextFormField(
                      controller: eventProvider.descriptionController,
                      autoValidateMode: AutovalidateMode.disabled,
                      label: "Event Description",
                      hintText: "Enter event description",
                      maxLines: 5,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                    ),
                    SizedBox(height: 20.h),
                    BahamasTextWidget(
                        text: "Upload images",
                        color: AppColors.blackBlue,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600),
                    SizedBox(height: 10.h),
                    /// Upload Image
                    Consumer<MyProfileProvider>(
                      builder:
                          (BuildContext context, controller, Widget? child) {
                        return InkWell(
                          onTap: () {
                            // Navigator.pushNamed(context, AppRoutes.testChart);
                            log("clicked");
                            eventProvider.pickImage(ImageSource.gallery);
                            // controller.getUploadGallery(context);
                          },
                          child: eventProvider.imageFile != null
                              ? SizedBox(
                                  height: 200,
                                  width: 250,
                                  child: Center(
                                    child: Image.file(eventProvider.imageFile!),
                                  ))
                              : Container(
                                  width: w,
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.4),
                                        blurRadius: 4,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 50.h,
                                        width: 50.h,
                                        decoration: BoxDecoration(
                                          color: AppColors.secondary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: controller.uploadImagePath !=
                                                  null
                                              ? ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          100.r),
                                                  child: Image.file(
                                                      File(controller
                                                          .uploadImagePath!
                                                          .path),
                                                      fit: BoxFit.cover,
                                                      height: 50.w,
                                                      width: 50.w))
                                              : Icon(
                                                  Icons.file_upload_outlined,
                                                  color: AppColors.white,
                                                ),
                                        ),
                                      ),
                                      hSizedBox1,
                                      BahamasTextWidget(
                                        text: "Upload Images",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackBlue,
                                      ),
                                      hSizedBox1,
                                      BahamasTextWidget(
                                        text: "jpeg, png",
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.grey,
                                      ),
                                    ],
                                  ),
                                ),
                        );
                      },
                    ),
                    SizedBox(height: 30.h),
                    eventProvider.isLoading
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : BahamasButton(
                            textStyle: GoogleFonts.montserrat(
                              color: AppColors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16.sp,
                            ),
                            radius: BorderRadius.circular(100.r),
                            onTap: () async {
                              if (formKeyEvent.currentState!.validate()) {
                                if (eventProvider.imageFile == null) {
                                  Utils.toastMessage("Please Upload a Image");
                                } else if (eventProvider.category.isEmpty) {
                                  Utils.toastMessage(
                                      "Please Select Event Category");
                                }else if(eventProvider.eventDate.isEmpty && eventProvider.eventStartTime.isEmpty && eventProvider.eventEndTime.isEmpty){
                                  Utils.toastMessage("Please Select Event Time");
                                } 
                                else {
                                  await eventProvider.createEvent();
                                }
                                // if(eventProvider)
                                // await eventProvider.createEvent();
                                // then((value) =>
                                //     Navigator.pushNamed(context, AppRoutes.createFeedbackScreen));
                              }
                            },
                            buttonText: 'Create Event'),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
