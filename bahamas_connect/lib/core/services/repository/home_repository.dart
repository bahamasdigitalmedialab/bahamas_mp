import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_connect/core/utils/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/home/model/homedata_model.dart';
import '../../routes/routes.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import 'package:flutter/material.dart';
class HomeRepository {
  Future<HomeDataModel?> fetchHomeData(String date) async {
    final url = Uri.parse(BhamasaApiConstant.getHomeData + date);

    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(LocalConfig.token);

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
        Utils.toastMessage("Incative Account - Please Login Again");
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['status'] == 200) {
        log("${response.statusCode} <== response");
        return HomeDataModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load home data");
        return null;
      }
    } catch (e ,stacked) {
      print("Error fetching home data: $e");
      print("Error fetching home data: $stacked");
      Utils.toastMessage("An error occurred while loading home data");
      return null;
    }
  }
}
