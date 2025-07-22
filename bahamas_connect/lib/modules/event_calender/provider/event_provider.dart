import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/services/remote/thread_response.dart';
import 'package:bahamas_connect/core/services/repository/event_repository.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:bahamas_connect/core/utils/utils.dart';
import 'package:bahamas_connect/main.dart';
import 'package:bahamas_connect/modules/event_calender/models/event_model.dart';
import 'package:excel/excel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/network/networkapiServices.dart';
import '../../../core/utils/api_constants.dart';
import '../../../models/constituency_model.dart';
import '../models/attendeelist_model.dart';
import '../models/category_model.dart';
import '../models/event_list_model.dart';
import '../models/feedbackCreate_model.dart';

class EventProvider extends ChangeNotifier {
  final descriptionController = TextEditingController();
  final eventTitleController = TextEditingController();
  final venueController = TextEditingController();
  final eventDateController = TextEditingController();
  final liveLinkController = TextEditingController();

  bool isLive = false;
  setIsLive(){
    isLive = !isLive;
    notifyListeners();
  }
  void openMapLocation(double lat, double lng) async {
    // final latu = double.parse(lat);
    // final logi = double.parse(lng);
    log("this is lat and long $lat and $lng");
    final Uri mapUri = Platform.isIOS
        ? Uri.parse('http://maps.apple.com/?q=$lat,$lng')
        : Uri.parse('https://maps.google.com/?q=$lat,$lng');

    if (await canLaunchUrl(mapUri)) {
      await launchUrl(mapUri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch map URL';
    }
  }

  EventListModel? _eventListModel;
  EventListModel? get eventListModel => _eventListModel;
  EventListModel? _upEventListModel;
  EventListModel? get upEventListModel => _upEventListModel;
  EventDetailModel? _eventDetailModel;
  EventDetailModel? get eventDetailModel => _eventDetailModel;
  AttendeeListModel? _attendeeList;
  AttendeeListModel? get attendeeList => _attendeeList;
  EventListModel? _upcomingEventList;
  EventListModel? get upcomingEventList => _upcomingEventList;
  EventListModel? _completedEventList;
  EventListModel? get completedEventList => _completedEventList;
  List<Category> _categories = [];
  List<Category> get categories => _categories;
  List<String> get categoryIds {
    return _categories.map((constituency) => constituency.id).toList();
  }

  List<String> get categoryNames {
    return _categories.map((constituency) => constituency.name).toList();
  }

  String eventDate = "";
  String eventStartTime = "";
  String eventEndTime = "";
  String category = "";
  String categoryId = "";
  String venue = "";
  String latitude = "";
  String longitude = "";
  String dateSelected = "";
  String ImageUrl = "";
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  File? imageFile;

  void clearFormData() {
    // log("clearing form data");
    category = "";
    categoryId = "";
    eventTitleController.clear();
    venue = "";
    venueController.clear();
    eventDateController.clear();
    eventStartTime = "";
    eventEndTime == "";
    eventDate == "";
    descriptionController.clear();
    imageFile = null;
    notifyListeners();
    // log("this is selected image address ==> ${imageFile?.path}");
  }
  void setStartEndDate(String value, String date, String time) {
    eventDate = value;
    eventStartTime = date;
    eventEndTime = time;
// eventDateController.text ="$value $date $time";
    eventDateController.text = "${changeDateYMD(value)}  $date-$time";
    notifyListeners();
  }

  void setDateSelected(String value) {
    dateSelected = value;
    notifyListeners();
  }

  List categoryList = ["General Event", "MP’s Public Appearance", "Project"];

  void changeCategory(String categoryS, catId) {
    category = categoryS;
    categoryId = catId;
    notifyListeners();
  }

  void setLocation(String lat, String lng, String name) {
    venue = name;
    latitude = lat;
    longitude = lng;
    notifyListeners();
  }

  void clearLocation() {
    venue = "";
    latitude = "";
    longitude = "";
    notifyListeners();
  }

  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  setImageUrl(String url) {
    ImageUrl = url;
    notifyListeners();
  }

  setImageFile(File file) {
    imageFile = file;
    notifyListeners();
  }

  setVenueController(String value) {
    venueController.text = value;
    notifyListeners();
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    final eventRepo = EventRepository();
    if (pickedFile != null) {
      final file = File(pickedFile.path);

      print("📷 Selected file: $file");
      print("📂 File path: ${file.path}");

      // setState(() {
      //   _imageFile = file;
      // });

      // Call the repository to upload the image

      ThreadResponse response = await eventRepo.uploadImage(file);
      response = response;
      if (response.status == "true") {
        setImageFile(file);
        log("file uploaded successfully");
      }
      // Print full response for debugging
      setImageFile(file);

      print("✅ Status: ${response.status}");
      print("📝 Message: ${response.statusText}");
    } else {
      print('⚠️ No image selected.');
    }
  }

//Create New Event
  Future<void> createEvent() async {
    setLoading(true);
    notifyListeners();
    final eventRepo = EventRepository();
    final prefs = await SharedPreferences.getInstance();
    final title = eventTitleController.text;
    final imageUrl = sp?.getString(LocalConfig.uploadedImage);

    final constituencyId = sp?.getString(LocalConfig.constituencyId);

    final description = descriptionController.text;
    final Map<String, dynamic>data = {
      "title": title,
      // if(isLive)
      //   "is_live" : true,
      // if(!isLive)
      "venue": venue,
      // if(!isLive)
      "lat": venue,
      // if(!isLive)
      "latitude": latitude,
      // if(!isLive)
      "longitude": longitude,
      "constituency_id": constituencyId,
      "category_id": categoryId,
      "date": eventDate,
      "time": eventStartTime,
      "end_time": eventEndTime,
      "description": description,
      "image": imageUrl,
    };
    final response = await eventRepo.createEvent(
      data
      // title,
      // venue,
      // latitude,
      // longitude,
      // categoryId,
      // eventStartTime,
      // eventDate,
      // description,
    );
    log("response in provider ==> ${response?.status} and status ${response?.statusText}");
    if (response?.status == 201 && response?.statusText == "SUCCESS") {
      sp?.putString(LocalConfig.feedbackEventId, response?.id);
      setLoading(false);
      // _eventListModel = response;
      Utils.greentoastMessage("Event Created Successfully");
      fetchUpcomingEvent().then(
        (value) => Navigator.pop(navKey.currentContext!),
      );
      clearFormData();
      notifyListeners();
    } else {
      Utils.toastMessage("Failed To Create Event");
      setLoading(false);
    }
    setLoading(false);
    notifyListeners();
  }
  Future<void> joinLiveEvent(String eventId) async {
    setLoading(true);
    final eventRepo = EventRepository();
    final response = await eventRepo.joinLiveEvent(eventId);
    log("response in provider ==> ${response?.status}");
    if (response?.status == 200) {
      setLoading(false);
      Utils.greentoastMessage("SuccessFully Joined Event");
      // Navigator.pop(navKey.currentContext!);
    } else if (response?.statusText == "BAD_REQUEST") {
      setLoading(false);
      Utils.toastMessage("Failed to Join Event");
    }
    notifyListeners();
  }
  Future<void> submitRsvp(String key, String eventId) async {
    setLoading(true);
    final eventRepo = EventRepository();
    final response = await eventRepo.submitRsvp(key, eventId);
    log("response in provider ==> ${response?.status}");
    if (response?.status == 200) {
      setLoading(false);
      Utils.greentoastMessage("SuccessFully Submitted RSVP");
      Navigator.pop(navKey.currentContext!);
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to Submitted RSVP");
    }
    notifyListeners();
  }

  Future<void> exportRSVPToExcel(List<Map<String, dynamic>> docs) async {
    final dir = await getApplicationDocumentsDirectory();
    final filePath = "${dir.path}/rsvp_list_${DateTime.now().microsecond}.xlsx";
    log('this is directory $dir $filePath');
    // final permission = await Permission.storage.request();
    // if (!permission.isGranted) return;

    final excel = Excel.createExcel();
    final sheet = excel['RSVP_List_${DateTime.now().microsecond}'];

    // Add header row
    sheet.appendRow([
      TextCellValue('S.No'),
      TextCellValue('Name'),
      TextCellValue('Mobile Number'),
      TextCellValue('Email'),
      TextCellValue('Verification Status'),
      TextCellValue('Status'),
      TextCellValue('Bio'),
    ]);

    // Add data rows
    for (int i = 0; i < docs.length; i++) {
      final user = docs[i]['user_id'];
      sheet.appendRow([
        TextCellValue('${i + 1}'),
        TextCellValue(user['name'] ?? ''),
        TextCellValue(
            '${user['country_code'] ?? ''} ${user['mobile_number'] ?? ''}'),
        TextCellValue(user['email'] ?? ''),
        TextCellValue(user['Verification_status'] ?? ''),
        TextCellValue(docs[i]['status'] ?? ''),
        TextCellValue(user['bio'] ?? ''),
      ]);
    }
    excel.delete('Sheet1');

    final file = File(filePath)
      ..createSync(recursive: true)
      ..writeAsBytesSync(excel.save()!);
    if (filePath.isNotEmpty) {
      log("file downloaded");

      Utils.actionSnackBar(
          "file Downloaded",
          SnackBarAction(
            label: "Open",
            onPressed: () {
              OpenFile.open(filePath); // Opens file using open_file package
            },
          ),
          navKey.currentContext!);
    } else {
      log("file not downloaded");
      Utils.snackBar("File Not Downloaded", navKey.currentContext!);
    }
    print('Excel saved to: $filePath');
  }

  Future<void> getFeedbackListAndExportToExcel(String eventId) async {
    String url =BhamasaApiConstant.getFeedBackList + eventId;
    // String url =
    //     'http://103.189.173.7:7200/api/mp/event/feedback-list/$eventId'; // 🔁 Replace with your real API
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    try {
      // final permission = await Permission.storage.request();
      // if (permission.isGranted == false) {
      //   print('Permission denied');
      //   return;
      // }
      final response = await http.get(Uri.parse(url), headers: headers);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List<dynamic> docs = jsonData['data']['list']['docs'];

        final excel = Excel.createExcel();
        final sheet = excel['FeedbackList${DateTime.now().microsecond}'];

        // Header
        sheet.appendRow([
          TextCellValue('S.No'),
          TextCellValue('Name'),
          // TextCellValue('Mobile'),
          TextCellValue('User Id'),
          TextCellValue('Email'),
          TextCellValue('Event Title'),
          TextCellValue('Venue'),
          TextCellValue('Date'),
          TextCellValue('Answers'),
        ]);

        // Rows
        for (int i = 0; i < docs.length; i++) {
          final item = docs[i];
          final user = item['feedback_by'];
          final event = item['event_id'];
          final answers = item['answers'] as List;

          final answersSummary = answers.map((a) {
            final answer = a['answer'];
            return answer is List ? answer.join(", ") : answer.toString();
          }).join(" | ");
          sheet.appendRow([
            TextCellValue('${i + 1}'),
            TextCellValue(user['name'] ?? ''),
            // TextCellValue(
            //     '${user['country_code'] ?? ''} ${user['mobile_number'] ?? ''}'),
            TextCellValue(user['_id'] ?? ''),
            TextCellValue(user['email'] ?? ''),
            TextCellValue(event['title'] ?? ''),
            TextCellValue(event['venue'] ?? ''),
            TextCellValue(event['date'] ?? ''),
            TextCellValue(answersSummary),
          ]);
        }
        final dir = await getExternalStorageDirectory();
        final filePath = '${dir!.path}/feedback_list_${DateTime.now().microsecond}.xlsx';
        final file = File(filePath)
          ..createSync(recursive: true)
          ..writeAsBytesSync(excel.save()!);
        if (filePath.isNotEmpty) {
          print('✅ Feedback Excel saved at: $filePath');
          Utils.actionSnackBar(
              "Excel File Downloaded",
              SnackBarAction(
                label: "Open",
                onPressed: () {
                  OpenFile.open(filePath); // Opens file using open_file package
                },
              ),
              navKey.currentContext!);
        }
      } else {
        print('❌ Failed: ${response.statusCode}');
      }
    } catch (e) {
      print('❗ Error fetching feedback: $e');
    }
  }

  bool buttonLoading = false;
  setbuttonLoading(bool value) {
    buttonLoading = value;
    notifyListeners();
  }
  void fetchAndExportRSVP(String eventId) async {
    final rsvpList = await getRSVPList(eventId);
    if (rsvpList.isNotEmpty) {
      await exportRSVPToExcel(rsvpList);
    } else {

      print('No data found or failed to fetch RSVP list');
      await exportRSVPToExcel(rsvpList);
    }
  }

  Future<List<Map<String, dynamic>>> getRSVPList(String eventId) async {
    String url = BhamasaApiConstant.getRsvpList + eventId; // Replace with your real API
    // String url =
    //     'http://103.189.173.7:7200/api/mp/event/RSVP-list/6853f7a821f09a91a1a40827'; // Replace with your real API
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    setbuttonLoading(true);
    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> docs = data['data']['list']['docs'];
        log("this is docs data ${docs.toString()}");
        setbuttonLoading(false);
        print("this is data from docs ${docs.cast<Map<String, dynamic>>()}");
        return docs.cast<Map<String, dynamic>>();
      } else {
        setbuttonLoading(false);

        print('Failed to fetch RSVP list: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      setbuttonLoading(false);
      print('Error fetching RSVP list: $e');
      return [];
    }
  }

  Future<void> fetchAttendeeList(String eventId) async {
    final eventRepo = EventRepository();
    // setLoading(true);
    final response = await eventRepo.fetchAttendeeList(eventId);
    log("this is attendee provider response ${response?.status}");
    if (response?.status == 200) {
      _attendeeList = response;
      notifyListeners();
// setLoading(false);
    } else {
      Utils.toastMessage("failed to Load Attendees List");
    }
    // setLoading(false);
  }

  Future<void> fetchCategoryList() async {
    final eventRepo = EventRepository();
    setLoading(true);
    final response = await eventRepo.fetchCategoryList();
    if (response != null && response.status) {
      _categories = response.data;
      setLoading(false);
      log("this is constituecies list length ${_categories.length.toString()}");
    }
    setLoading(false);
  }

//Fetch Events
  Future<void> fetchEventDetail(String eventDetail) async {
    final eventRepo = EventRepository();
    setLoading(true);
    final response = await eventRepo.fetchEventDetails(eventDetail);
    log("response in fetch event Detail Provider ==> ${response?.status}");
    if (response?.status == 200) {
      _eventDetailModel = response;
      setLoading(false);
    }
    setLoading(false);
  }

  bool eventLoading = false;
  seteventLoading(bool value) {
    eventLoading = value;
    notifyListeners();
  }
  Future<void> fetchEventByDate(String date) async {
    final eventRepo = EventRepository();
    final prefs = await SharedPreferences.getInstance();
// final date = changeDateYMD(DateTime.now().toString());
    setLoading(true);
    notifyListeners();

    final response = await eventRepo.fetchEventList("date=$date");
    log("response in provider ==> ${response?.status}");
    if (response?.status == 200) {
      _eventListModel = response;
      setLoading(false);
      notifyListeners();
    }
    setLoading(false);
    notifyListeners();
  }
  Future<void> fetchUpEventByDate(String date) async {
    final eventRepo = EventRepository();
    final prefs = await SharedPreferences.getInstance();
    final TodayDate = changeDateYMD(DateTime.now().toString());

// final date = changeDateYMD(DateTime.now().toString());
    setLoading(true);
    notifyListeners();
    if(date == TodayDate) {
      final response = await eventRepo.fetchEventList("filter=Upcoming");
      if (response?.status == 200) {
        setLoading(false);
_upEventListModel = response;
        notifyListeners();
      }
    }else {
      final response = await eventRepo.fetchEventList("date=$date");
      log("response in provider ==> ${response?.status}");
      if (response?.status == 200) {
        setLoading(false);
        _upEventListModel = response;
        notifyListeners();
      }
    }


    setLoading(false);
    notifyListeners();
  }
  Future<void> fetchUpcomingEvent() async {
    final eventRepo = EventRepository();
    setLoading(true);
    notifyListeners();
    final response = await eventRepo.fetchEventList("filter=Upcoming");
    log("response in provider ==> ${response?.status}");
    if (response?.status == 200) {
      _upcomingEventList = response;
      setLoading(false);
      notifyListeners();
    }
    setLoading(false);
    notifyListeners();
  }

  Future<void> fetchCompletedEvent() async {
    final eventRepo = EventRepository();
    setLoading(true);
    notifyListeners();

    final response = await eventRepo.fetchEventList("filter=Completed");
    log("response in completed event provider ==> ${response?.status}");
    if (response?.status == 200) {
      _completedEventList = response;
      setLoading(false);
      notifyListeners();
    }
    setLoading(false);
    notifyListeners();
  }
}
