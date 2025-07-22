import 'dart:convert';

import 'package:bahamas_connect/core/services/repository/auth_repository.dart';
import 'package:bahamas_connect/modules/issues/models/issue_detail_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/issues/models/issue_report_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import 'package:flutter/material.dart';
class IssueRepository {
  Future<IssueReportModel?> fetchIssueReportedList() async {
    final url = Uri.parse(BhamasaApiConstant.issueReportList);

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
        return IssueReportModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load issues");
        return null;
      }
    } catch (e, stacked) {
      print("Error fetching issue list: $e");
      print("Error fetching issue list: $stacked");
      Utils.toastMessage("An error occurred while loading issue list");
      return null;
    }
  }
  Future<IssueDetailModel?> fetchIssueDetail(String issueId) async {
    final url = Uri.parse(BhamasaApiConstant.issueReportDetail + issueId);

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
        return IssueDetailModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load issue Detail");
        return null;
      }
    } catch (e,stacked) {
      print("Error fetching issue Detail: $e");
      print("Error fetching issue  11: $stacked");
      Utils.toastMessage("An error occurred while loading issue Detail");
      return null;
    }
  }
  Future<ApiResponse?> changeIssueStatus(String issueId, String stage, String? description) async {
    final url = Uri.parse(BhamasaApiConstant.changeIssueStatus + issueId);

       final token = sp?.getString(LocalConfig.token);
    final Map<String, dynamic>data = {
      "stage" : stage,

    };
    final Map<String, dynamic>dataWithDescription = {
      "stage" : stage,
      'comment' : description
    };
    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    
    };

    try {
      final response = await http.post(url, headers: headers, body: jsonEncode(description!.isEmpty ? data : dataWithDescription));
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
        return ApiResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to change Status");
        return null;
      }
    } catch (e,stacked) {
      print("Error changing issue status: $e");
      print("Error changing issue status: $stacked");
      Utils.toastMessage("An error occurred while changing status");
      return null;
    }
  }
  Future<ApiResponse?> assignIssue(String issueId, String assignedTo) async {
    final url = Uri.parse(BhamasaApiConstant.assignIssue + issueId);

       final token = sp?.getString(LocalConfig.token);
    final Map<String, dynamic>data = {
      "assign_to" : assignedTo
    };
    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",

    };

    try {
      final response = await http.post(url, headers: headers, body: jsonEncode(data));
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
        return ApiResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to assign Issue");
        return null;
      }
    } catch (e,stacked) {
      print("Error assigning Issue: $e");
      print("Error assigning Issue: $stacked");
      Utils.toastMessage("An error occurred while assigning Issue");
      return null;
    }
  }
}