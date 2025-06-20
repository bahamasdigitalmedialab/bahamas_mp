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
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/services/network/networkapiServices.dart';
import '../../../core/utils/api_constants.dart';
import '../../../models/constituency_model.dart';
import '../models/category_model.dart';
import '../models/event_list_model.dart';
import '../models/feedbackCreate_model.dart';


class EventProvider extends ChangeNotifier {



  final  descriptionController = TextEditingController();
  final  eventTitleController = TextEditingController();
  final  venueController = TextEditingController();
  final  eventDateController = TextEditingController();



  EventListModel? _eventListModel;
  EventListModel? get eventListModel => _eventListModel;
  EventDetailModel? _eventDetailModel;
  EventDetailModel? get eventDetailModel => _eventDetailModel;
  EventListModel? _upcomingEventList;
  EventListModel? get upcomingEventList => _upcomingEventList;
  EventListModel? _completedEventList;
  EventListModel? get completedEventList => _completedEventList;
  List<Category> _categories = [];
  List<Category> get categories => _categories;
  List<String> get categoryNames {
    return _categories.map((constituency) => constituency.name).toList();
  }
  String startEndDateTime = "";
  String eventDate = "";
  String eventTime = "";
  String category = "";
  String venue = "";
  String latitude = "";
  String longitude = "";
  String dateSelected = "";
  String ImageUrl= "";
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  File? imageFile;
void clearFormData(){
  log("clearing form data");
  category = "";
  eventTitleController.clear();
  venue = "";
  venueController.clear();
  eventDateController.clear();
  startEndDateTime = "";
  descriptionController.clear();
  imageFile =  null;
  
  notifyListeners();
  log("this is selected image address ==> ${imageFile?.path}");
}
  void setStartEndDate(String value,){
    startEndDateTime = value;
    // eventDate = date;
    // eventTime = time;
// eventDateController.text ="$value $date $time";
eventDateController.text =value;
    notifyListeners();
  }

  void setDateSelected(String value){
    dateSelected = value;
    notifyListeners();
  }
  List categoryList = ["General Event","MP’s Public Appearance","Project"];

  void changeCategory(String categoryS) {
    category = categoryS;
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

setLoading(bool value){
  _isLoading = value;
  notifyListeners();
}

setImageUrl(String url ){
  ImageUrl = url;
  notifyListeners();
}
setImageFile(File file ){
  imageFile = file;
  notifyListeners();
}
setVenueController(String value ){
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
      response= response;
      if(response.status == "true"){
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
final description = descriptionController.text;
    final response = await eventRepo.createEvent(title, venue, category , eventDate, eventTime ,description,);
    log("response in provider ==> ${response?.status} and status ${response?.statusText}");
    if(response?.status == 201 && response?.statusText == "SUCCESS"){
sp?.putString(LocalConfig.feedbackEventId, response?.id);

      // _eventListModel = response;


 Utils.greentoastMessage("Event Created Successfully");
setLoading(false);

      Navigator.pop(navKey.currentContext!);
clearFormData();
notifyListeners();
    } else {
    Utils.toastMessage("Failed To Create Event");
    setLoading(false);

    }
    setLoading(false);
    notifyListeners();

  }

//
  Future<void> submitRsvp(String key, String eventId) async {
    setLoading(true);
    final eventRepo = EventRepository();
    final response = await eventRepo.submitRsvp(key, eventId);
    log("response in provider ==> ${response?.status}");
    if(response?.status == 200 ){
      setLoading(false);
      Utils.greentoastMessage("SuccessFully Submitted RSVP");
      Navigator.pop(navKey.currentContext!);
    }
    else {
      setLoading(false);
      Utils.toastMessage("Failed to Submitted RSVP");

    }
    notifyListeners();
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
  if(response?.status == 200 ){
    _eventDetailModel = response;
    setLoading(false);
  }
  setLoading(false);

}
  Future<void> fetchEventByDate() async {
  final eventRepo = EventRepository();
    final prefs = await SharedPreferences.getInstance();
final date = changeDateYMD(DateTime.now().toString());
    setLoading(true);
notifyListeners();

  final response = await eventRepo.fetchEventList("date=$date");
  log("response in provider ==> ${response?.status}");
  if(response?.status == 200 ){
    _eventListModel = response;
    setLoading(false);
    notifyListeners();
  }
  setLoading(false);
  notifyListeners();

}
  Future<void> fetchUpcomingEvent() async {
  final eventRepo = EventRepository();
    setLoading(true);
notifyListeners();

  final response = await eventRepo.fetchEventList("");
  log("response in provider ==> ${response?.status}");
  if(response?.status == 200 ){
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

  final response = await eventRepo.fetchEventList("filter=completed");
  log("response in completed event provider ==> ${response?.status}");
  if(response?.status == 200 ){
    _completedEventList = response;
    setLoading(false);
    notifyListeners();
  }
  setLoading(false);
  notifyListeners();

}
}