import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/core/services/remote/thread_response.dart';
import 'package:bahamas_connect/modules/event_calender/models/event_list_model.dart';
import 'package:bahamas_connect/modules/event_calender/models/event_model.dart';
import 'package:bahamas_connect/modules/event_calender/models/feedbackCreate_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../main.dart';
import '../../../models/constituency_model.dart';
import '../../../modules/event_calender/models/attendeelist_model.dart';
import '../../../modules/event_calender/models/category_model.dart';
import '../../../modules/event_calender/models/feedback_question_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import '../network/networkapiServices.dart';



class EventRepository {


  Future<AttendeeListModel?> fetchRsvpList(String eventId) async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    // final url = BhamasaApiConstant.getCategoryList + eventId;
    final url = Uri.parse(BhamasaApiConstant.getRsvpList + eventId);

    try {
      // final response = await apiServices.getGetApiResponse(url, headers);
      // log("this is response for attendeeList ${response?.status}");
      final response = await http.get(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);
      log("${jsonResponse.toString()} <== this is attendee repo response response");
      // if (jsonResponse['status'] == 200) {
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
          if (jsonResponse['status'] == 200) {
            log("${response.statusCode} <== response");

            return AttendeeListModel.fromJson(jsonResponse);
          } else {
            print("Failed to load Attendee List");
            return AttendeeListModel.fromJson(jsonResponse);

        return null;
      }
     }catch (e) {
      print("Error fetching constituency list: $e");
      return null;
    }
  }
  Future<AttendeeListModel?> fetchAttendeeList(String eventId) async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    // final url = BhamasaApiConstant.getCategoryList + eventId;
    final url = Uri.parse(BhamasaApiConstant.getAttendeeList + eventId);

    try {
      // final response = await apiServices.getGetApiResponse(url, headers);
      // log("this is response for attendeeList ${response?.status}");
      final response = await http.get(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);
      log("${jsonResponse.toString()} <== this is attendee repo response response");
      // if (jsonResponse['status'] == 200) {
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
          if (jsonResponse['status'] == 200) {
            log("${response.statusCode} <== response");

            return AttendeeListModel.fromJson(jsonResponse);
          } else {
            print("Failed to load Attendee List");
            return AttendeeListModel.fromJson(jsonResponse);

        return null;
      }
     }catch (e) {
      print("Error fetching constituency list: $e");
      return null;
    }
  }
  Future<CategoryModel?> fetchCategoryList() async {
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
    };
    final apiServices = NetworkApiService();
    final url = BhamasaApiConstant.getCategoryList;

    try {
      final response = await apiServices.getGetApiResponse(url, headers);

      if (response != null && response.status) {
        return CategoryModel.fromJson(response.body);
      } else {
        print("Failed to load constituencies");
        return null;
      }
    } catch (e) {
      print("Error fetching constituency list: $e");
      return null;
    }
  }
  Future<FeedbackListModel?> getFeedback(String eventId) async {
    final url = Uri.parse(BhamasaApiConstant.getFeedBackQuestion);

       final token = sp?.getString(LocalConfig.token);
    // final eventId = sp.getString(LocalConfig.feedbackEventId);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.get(url, headers: headers);

      final jsonResponse = jsonDecode(response.body);
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200 || jsonResponse['status'] == 201) {
        log("${response.statusCode} <== response");
        return FeedbackListModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load FeedBack Questions");
        return null;
      }
    } catch (e ,stacked) {
      print("Error loading FeedBack Questions: $e");
      print("Error loading FeedBack Questions: $stacked");
      Utils.toastMessage("An error occurred while loading FeedBack Questions");
      return null;
    }
  }
  Future<ThreadResponse?> createFeedbackQuestion(List<FeedbackQuestionModel> questions
    ) async
  {
    final url = Uri.parse(BhamasaApiConstant.createFeedBackQuestion);

       final token = sp?.getString(LocalConfig.token);
    final eventId = sp?.getString(LocalConfig.feedbackEventId);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }
    final Map<String, dynamic>data = {
      "event_id": eventId,
      "qna": questions.map((q) => q.toJson()).toList(),
    };


    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.post(url, headers: headers, body: jsonEncode(data));

      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response response");
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200 || jsonResponse['status'] == 201) {
        log("${response.statusCode} <== response");
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Save FeedBack Questions");
        return null;
      }
    } catch (e ,stacked) {
      print("Error Saving FeedBack Questions: $e");
      print("Error Saving FeedBack Questions: $stacked");
      Utils.toastMessage("An error occurred while Saving FeedBack Questions");
      return null;
    }
  }
  // Future<EventResponse?> createEvent(String title,String venue,dynamic latitude, dynamic longitude, String categoryId, String eventDate,
  //     String eventStartTime,String eventEndTime,String description) async
  Future<EventResponse?> createEvent(dynamic data) async
  {
    final url = Uri.parse(BhamasaApiConstant.createEvent);

       final token = sp?.getString(LocalConfig.token);
    final imageUrl = sp?.getString(LocalConfig.uploadedImage);
    final constituencyId = sp?.getString(LocalConfig.constituencyId);
   final  is_rsvp = false;

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }
    // final Map<String, dynamic>data = {
    //   "title": title,
    //   "venue": venue,
    //   "lat": venue,
    //   "latitude": latitude,
    //   "longitude": longitude,
    //   "constituency_id": constituencyId,
    //   "category_id": categoryId,
    //   "date": eventDate,
    //   "time": eventStartTime,
    //   "end_time": eventEndTime,
    //   "description": description,
    //   "image": imageUrl,
    // };
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.post(url, headers: headers, body: jsonEncode(data));

      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response response");
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 201) {
        log("${response.statusCode} <== response");
        return EventResponse.fromJson(jsonResponse);
      } else {
        return EventResponse.fromJson(jsonResponse);

        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to create Event");
        return null;
      }
    } catch (e ,stacked) {
      print("Error creating Event: $e");
      print("Error creating Event: $stacked");
      // Utils.toastMessage("An error occurred while creating Event");
      return null;
    }
  }
  Future<ThreadResponse?> submitFeedBack(String eventId , dynamic data) async {
    final url = Uri.parse(BhamasaApiConstant.submitEventFeedBack + eventId);

       final token = sp?.getString(LocalConfig.token);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.post(url, headers: headers, body: data);
      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response");
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200) {
        log("${response.statusCode} <== response");

        return ThreadResponse.fromJson(jsonResponse);

      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to submit FeedBack");
        // Navigator.popAndPushNamed(navKey.currentContext!, AppRoutes.eventCalender);

        return null;
      }
    } catch (e ,stacked) {
      print("Error Submitting FeedBack: $e");
      print("Error Submitting FeedBack: $stacked");
      Utils.toastMessage("An error occurred while submitting FeedBack");
      return null;
    }
  }
  Future<ThreadResponse?> joinLiveEvent(String eventId) async {
    final url = Uri.parse(BhamasaApiConstant.joinLiveEvent);

       final token = sp?.getString(LocalConfig.token);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }
    final Map<String, dynamic>data = {
   'event_id': eventId
    };
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.post(url, headers: headers, body: jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response");
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200) {
        log("${response.statusCode} <== response");
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        return ThreadResponse.fromJson(jsonResponse);

      }
    } catch (e ,stacked) {
      print("Error Joining Live Event: $e");
      print("Error Joining Live Event: $stacked");
      Utils.toastMessage("An error occurred while Joining Live Event");
      return null;
    }
  }
  Future<ThreadResponse?> submitRsvp(String status, String eventId) async {
    final url = Uri.parse(BhamasaApiConstant.submitRsvp + eventId);

       final token = sp?.getString(LocalConfig.token);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }
    final Map<String, dynamic>data = {
   'status': status
    };
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.post(url, headers: headers, body: jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response");
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200) {
        log("${response.statusCode} <== response");

        return ThreadResponse.fromJson(jsonResponse);

      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to submit Rsvp");
        return null;
      }
    } catch (e ,stacked) {
      print("Error submitting Rsvp: $e");
      print("Error submitting Rsvp: $stacked");
      Utils.toastMessage("An error occurred while submitting Rsvp");
      return null;
    }
  }
  Future<EventDetailModel?> fetchEventDetails(String eventId) async {
    final url = Uri.parse(BhamasaApiConstant.eventDetail + eventId);

       final token = sp?.getString(LocalConfig.token);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.get(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response response");
final message = jsonResponse["message"];
log("${jsonResponse['status']} <== response");

if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200) {

        return EventDetailModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load Event Detail");
        return null;
      }
    } catch (e ,stacked) {
      print("Error loading Event Detail: $e");
      print("Error loading Event Detail: $stacked");
      Utils.toastMessage("An error occurred while loading Event Detail");
      return null;
    }
  }

  Future<EventListModel?> fetchEventList(String key) async {
    final url = Uri.parse(BhamasaApiConstant.eventList + key);

       final token = sp?.getString(LocalConfig.token);

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
final response = await http.get(url, headers: headers);

      final jsonResponse = jsonDecode(response.body);
log("${response.statusCode} <== this is response response");
final message = jsonResponse["message"];
if (message == "ACCOUNT_INACTIVE") {
   Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
  Navigator.pushNamedAndRemoveUntil(
    navKey.currentContext!,
    AppRoutes.signin,
        (route) => false,
  );
  // Return early if needed
} else
      if (jsonResponse['status'] == 200) {
        log("${response.statusCode} <== response");

        return EventListModel.fromJson(jsonResponse);
      } else {
        return EventListModel.fromJson(jsonResponse);

        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to load Event List");
        return null;
      }
    } catch (e ,stacked) {
      print("Error loading Event List: $e");
      print("Error loading Event List: $stacked");
      // Utils.toastMessage("An error occurred while loading Event List");
      return null;
    }
  }
  Future<ThreadResponse> uploadImage(File imageFile) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(BhamasaApiConstant.uploadImage),
      );

      // Add headers
      request.headers.addAll({
        "Content-Type": "multipart/form-data",
        "Connection": "Keep-Alive",
      });

      // Add the image file
      request.files.add(await http.MultipartFile.fromPath(
        'file', // should match API's expected field name
        imageFile.path,
      ));

      // Add the 'type' field (if needed)
      request.fields['type'] = 'image';

      // Send request
      final response = await request.send();
      final responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonRes = json.decode(responseData);

        // ✅ Extract image URL from result array
        final String? imageUrl = (jsonRes['result'] as List).isNotEmpty
            ? jsonRes['result'][0]
            : null;
        log("this is log ${response.statusCode.toString() } $imageUrl");
        if (jsonRes['status'] == true && imageUrl != null) {
          // ✅ Update the provider with the uploaded image URL
          // context.read<AuthenticationProvider>().setUploadedImageUrl(imageUrl);
          sp?.putString(LocalConfig.uploadedImage, imageUrl);

// authProvider.setUploadedImageUrl(imageUrl);
          return ThreadResponse.fromJson({
            'status': true,
            'message': jsonRes['message'] ?? 'Image updated successfully',
          });
        } else {
          return ThreadResponse.fromJson({
            'status': false,
            'message': jsonRes['message'] ?? 'Image upload failed',
          });
        }
      } else {
        final jsonRes = json.decode(responseData);
        return ThreadResponse.fromJson({
          'status': false,
          'message': jsonRes['message'] ?? 'Image update failed',
        });
      }
    } catch (e) {
      return ThreadResponse.fromJson({
        'status': false,
        'message': 'Network error: $e',
      });
    }
  }

}
