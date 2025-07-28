import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/services/repository/auth_repository.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../../../main.dart';
import '../../../modules/notification/models/NotificationListModel.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';

class NotificationRepo {

  Future<NotificationListModel?> NotificationList() async {
    final url = Uri.parse(BhamasaApiConstant.notificationGetApi);
       final token = sp?.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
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
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return NotificationListModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch Notification List");
        return NotificationListModel.fromJson(jsonResponse);
      }
    } catch (e, stacked) {
      print("Error fetch content: $e");
      print("Error fetch content: $stacked");
      Utils.toastMessage("An error occurred while fetch Notification List");
      return null;
    }
  }
  Future<ApiResponse?> ReadNotification(String NotificationId) async {
    final url = Uri.parse(BhamasaApiConstant.readAllNotificationGetApi + NotificationId);
       final token = sp?.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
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
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return ApiResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Reading Notification");
        return ApiResponse.fromJson(jsonResponse);
      }
    } catch (e, stacked) {
      print("Error While Reading Notification: $e");
      print("Error While Reading Notification: $stacked");
      Utils.toastMessage("An error occurred while reading Notification");
      return null;
    }
  }
  Future<ApiResponse?> unReadNotification(String notificationId) async {
    final url = Uri.parse(BhamasaApiConstant.unReadAllNotificationGetApi + notificationId);
       final token = sp?.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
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
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return ApiResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to UnReading Notification");
        return ApiResponse.fromJson(jsonResponse);
      }
    } catch (e, stacked) {
      print("Error While UnReading Notification: $e");
      print("Error While UnReading Notification: $stacked");
      Utils.toastMessage("An error occurred while UnReading Notification");
      return null;
    }
  }
  Future<ApiResponse?> deleteNotification(String notificationId) async {
    final url = Uri.parse(BhamasaApiConstant.deleteNotificationGetApi + notificationId);
       final token = sp?.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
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
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        return ApiResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to Delete Notification");
        return ApiResponse.fromJson(jsonResponse);
      }
    } catch (e, stacked) {
      print("Error While Deleting Notification: $e");
      print("Error While Deleting Notification: $stacked");
      Utils.toastMessage("An error occurred while Deleting Notification");
      return null;
    }
  }
  Future<ApiResponse?> turnOnOff() async {
    final url = Uri.parse(BhamasaApiConstant.turnOnOffApiPostApi);
       final token = sp?.getString(LocalConfig.token);
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
      final response = await http.post(url, headers: headers);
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
      if (response.statusCode == 200 && jsonResponse['status'] == true) {
        return ApiResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to Delete Notification");
        return ApiResponse.fromJson(jsonResponse);
      }
    } catch (e, stacked) {
      print("Error While Turning Notification: $stacked");
      Utils.toastMessage("An error occurred while Turning Notification");
      return null;
    }
  }

}