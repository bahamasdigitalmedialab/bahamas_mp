import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/profile/profile_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import 'package:bahamas_connect/core/services/repository/auth_repository.dart';
import 'package:flutter/material.dart';

class ProfileRepo {
  Future<ApiResponse?> updateProfile(dynamic data) async {
    final url = Uri.parse(BhamasaApiConstant.updateProfile);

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
      final response = await http.post(url, headers: headers ,body: jsonEncode(data));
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
      if (response.statusCode == 200 && jsonResponse['status'] == true) {
        log("update profile response ==>  ${jsonResponse["data"]}");
        return ApiResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Update Profile");
        return null;
      }
    } catch (e) {
      print("Error Updating Profile: $e");
      Utils.toastMessage("An error occurred while Updating Profile");
      return null;
    }
  }

}

