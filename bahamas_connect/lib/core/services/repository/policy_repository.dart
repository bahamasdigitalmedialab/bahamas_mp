import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bahamas_connect/core/services/repository/auth_repository.dart';

import '../../../main.dart';
import '../../../modules/manage_policy/models/policydetail_model.dart';
import '../../../modules/manage_policy/models/policylist_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import 'package:flutter/material.dart';

class PolicyRepo {

  Future<PolicyListModel?> fetchPolicyList() async {
    final url = Uri.parse(BhamasaApiConstant.fetchPolicyList);

       final token = sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.get(url, headers: headers );
      final jsonResponse = jsonDecode(response.body);
log("response status code in repo ==> ${response.statusCode}");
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
      if (response.statusCode == 200 && jsonResponse['message'] == "List") {
        log("fetch policy List ==>  ${jsonResponse["data"]}");
        return PolicyListModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch policy list");
        return PolicyListModel.fromJson(jsonResponse);

      }
    } catch (e,stack) {
      print("Error fetching policy list: $e");
      print("Error fetching policy list: $stack");
      Utils.toastMessage("An error occurred while fetching policy list");
      return null;
    }
  }
  Future<PolicyDetailModel?> fetchPolicyDetail(String policyId) async {
    final url = Uri.parse(BhamasaApiConstant.fetchPolicyDetail + policyId);

       final token = sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.get(url, headers: headers );
      final jsonResponse = jsonDecode(response.body);
log("response status code in repo ==> ${response.statusCode}");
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
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        log("fetch policy List ==>  ${jsonResponse["data"]}");
        return PolicyDetailModel.fromJson(jsonResponse);
      } else {
        Utils.greentoastMessage(jsonResponse['message'] ?? "Failed to fetch policy Details");
        return PolicyDetailModel.fromJson(jsonResponse);

      }
    } catch (e,stack) {
      print("Error fetching policy Details: $e");
      print("Error fetching policy Details: $stack");
      Utils.toastMessage("An error occurred while fetching policy Details");
      return null;
    }
  }

  /// Change Policy Status
  Future<PolicyListModel?> changePolicyStatus(String policyId) async {
    final url = Uri.parse(BhamasaApiConstant.changePolicyStatus + policyId);

       final token = sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.put(url, headers: headers );
      final jsonResponse = jsonDecode(response.body);
log("response status code in repo ==> ${response.statusCode}");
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
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        log("fetch policy List ==>  ${jsonResponse["data"]}");
        return PolicyListModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to change Policy Status");
        return PolicyListModel.fromJson(jsonResponse);

      }
    } catch (e,stack) {
      print("Error Changing Policy Status: $e");
      print("Error Changing Policy Status: $stack");
      Utils.toastMessage("An error occurred while Changing Policy Status");
      return null;
    }
  }
  /// Add Policy
  Future<ApiResponse?> createPolicy(dynamic data,) async {
    final url = Uri.parse(BhamasaApiConstant.createNewPolicy );

       final token = sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.post(url, headers: headers , body: jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
log("response status code in repo ==> ${response.statusCode}");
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
      if (response.statusCode == 200 && jsonResponse['message'] == "Policy created successfully") {

        return ApiResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Create Policy");
        return ApiResponse.fromJson(jsonResponse);

      }
    } catch (e,stack) {
      print("Error Creating Policy Status: $e");
      print("Error Creating Policy Status: $stack");
      Utils.toastMessage("An error occurred while Creating Policy");
      return null;
    }
  }
  Future<ApiResponse?> editPolicy(dynamic data ,String policyId) async {
    final url = Uri.parse(BhamasaApiConstant.createNewPolicy + policyId);

       final token = sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.post(url, headers: headers , body: jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
log("response status code in repo ==> ${response.statusCode}");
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
      if (response.statusCode == 200 && jsonResponse['message'] == "Policy updated successfully") {

        return ApiResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to Update Policy");
        return ApiResponse.fromJson(jsonResponse);

      }
    } catch (e,stack) {
      print("Error Updating Policy Status: $e");
      print("Error Updating Policy Status: $stack");
      Utils.toastMessage("An error occurred while Updating Policy");
      return null;
    }
  }

}
class PolicyModel {
  final dynamic title;
  final dynamic description;
  final dynamic content;
  final dynamic categorytags;
  final dynamic effectivedate;

  PolicyModel({required this.title, this.description,this.content,this.categorytags, this.effectivedate});

  factory PolicyModel.fromJson(Map<String, dynamic> json) {
    return PolicyModel(
      title: json['title'],
      description: json['description'],
      content: json['content'],
      categorytags: json['category_tags'],
      effectivedate: json['effective_date'],
    );
  }
}