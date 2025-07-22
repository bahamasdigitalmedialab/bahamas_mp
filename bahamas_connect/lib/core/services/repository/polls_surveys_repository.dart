import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_connect/modules/polls_and_surveys/models/poll_average_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/polls_and_surveys/models/pollsSurveyQuestion_model.dart';
import '../../../modules/polls_and_surveys/models/polls_and_surveys_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import 'package:flutter/material.dart';
class PollsRepository {

  //fetch list
  Future<PollsAndSurveysModel?> fetchPollsAndSurveysList(String type) async {
    final url = Uri.parse(BhamasaApiConstant.pollsSurveyListApi  + type);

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
      log("fetch polls status Text : ${jsonResponse['statusText']}");
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (jsonResponse['statusText'] == "SUCCESS") {
        return PollsAndSurveysModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load polls & surveys");
        return null;
      }
    } catch (e, stack) {
      print("Error fetching polls & surveys: $e");
      print("Error fetching polls & surveys: $stack");
      // Utils.toastMessage("An error occurred while loading polls & surveys");
      return null;
    }
  }

  //delete polls and survey
  Future<PollsResponse?> editPollSurvey( dynamic data, String id) async {
    final url = Uri.parse(BhamasaApiConstant.editPollSurveyApi + id);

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
      log("this is final url for edit polls ==> $url");
      final response = await http.post(url, headers: headers, body:jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        return PollsResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to create poll");
        return null;
      }
    } catch (e) {
      print("Error creating poll: $e");
      Utils.toastMessage("An error occurred while creating poll");
      return null;
    }
  }
  Future<PollsResponse?> createNewPoll( dynamic data) async {
    final url = Uri.parse(BhamasaApiConstant.createPollApi);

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
      log("this is final url for create poll ==> $url");
      final response = await http.post(url, headers: headers, body:jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        return PollsResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to create poll");
        return null;
      }
    } catch (e) {
      print("Error creating poll: $e");
      Utils.toastMessage("An error occurred while creating poll");
      return null;
    }
  }
  Future<PollsResponse?> deletePollAndSurvey(String pollsurveyId) async {
    final url = Uri.parse(BhamasaApiConstant.deletePollSurveyApi  + pollsurveyId);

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
      log("this is final url for delete poll ==? $url");
      final response = await http.post(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        return PollsResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Delete polls & surveys");
        return null;
      }
    } catch (e) {
      print("Error fetching polls & surveys: $e");
      Utils.toastMessage("An error occurred while deleting polls & surveys");
      return null;
    }
  }

  // change status to Active - InActive
  Future<PollsResponse?> changeStatusPollAndSurvey(String pollsurveyId) async {
    final url = Uri.parse(BhamasaApiConstant.changeStatusPollSurveyApi  + pollsurveyId);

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
      final response = await http.post(url, headers: headers);
      final jsonResponse = jsonDecode(response.body);
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 || jsonResponse['statusText'] == "SUCCESS") {
        return PollsResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Change Status Of polls/surveys");
        return null;
      }
    } catch (e, stacked) {
      print("Error fetching polls & surveys: $e");
      print("Error fetching polls & surveys: $stacked");
      Utils.toastMessage("An error occurred while Change Status Of polls/surveys");
      return null;
    }
  }

  //Polls & Survey Question List
  Future<PollResultModel?> fetchPollResult(String pollsurveyId) async {
    final url = Uri.parse(BhamasaApiConstant.pollResultApi  + pollsurveyId);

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
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return PollResultModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to poll/Survey Result");
        return null;
      }
    } catch (e) {
      print("Error fetching poll/survey Result: $e");
      Utils.toastMessage("An error occurred while loading poll/survey's Result");
      return null;
    }
  }
  Future<PollQuestionListModel?> fetchPollSurveyQuestion(String pollsurveyId) async {
    final url = Uri.parse(BhamasaApiConstant.pollSurveyQuestionListApi  + pollsurveyId);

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
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return PollQuestionListModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to poll/Survey Questions");
        return null;
      }
    } catch (e) {
      print("Error fetching poll/survey Questions: $e");
      Utils.toastMessage("An error occurred while loading poll/survey's Questions");
      return null;
    }
  }
  Future<PollsResponse?> submitQnaResponse(String pollsurveyId,List<Map<String, dynamic>> answers ) async {
    final url = Uri.parse(BhamasaApiConstant.submitQnaResponseApi  + pollsurveyId);

    log("this is answer qna repo  ==> $url and answer response ==>> $answers");

       final token = sp?.getString(LocalConfig.token);
    // final body = {
    //   "poll_id": pollsurveyId,
    //   "responses": answers,
    // };
    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.post(url, headers: headers,body: jsonEncode(answers));
      log("this is response code ==> ${response.statusCode}");

      final jsonResponse = jsonDecode(response.body);
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
         Utils.toastMessage("Incative Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return PollsResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Submit Response");
        return null;
      }
    } catch (e, stack) {
      print("Error Submitting Response Error: $e");
      print("Error Submitting Response Error: $stack");
      Utils.toastMessage("An error occurred while Submitting Response");
      return null;
    }
  }


}
