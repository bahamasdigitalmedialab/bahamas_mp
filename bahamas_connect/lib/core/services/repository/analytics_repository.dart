import 'dart:convert';
import 'package:bahamas_connect/main.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../modules/access_analytics/models/analytics_model.dart';
import '../../../modules/access_analytics/models/metrics_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import 'package:flutter/material.dart';
class AnalyticsRepo {
  Future<DashboardAnalyticsModel?> fetchAnalytics() async {
    final url = Uri.parse(BhamasaApiConstant.analytics);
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
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        return DashboardAnalyticsModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch Analytics Report");
        return null;
      }
    } catch (e, stack) {
      print("Error fetch Analytics Report: $e");
      print("Error fetch Analytics Report: $stack");
      Utils.toastMessage("An error occurred while fetch Analytics Report");
      return null;
    }
  }
  Future<PerformanceMetricsModel?> fetchMetrics() async {
    final url = Uri.parse(BhamasaApiConstant. metrics);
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
      if (response.statusCode == 200 && jsonResponse['statusText'] == "SUCCESS") {
        return PerformanceMetricsModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch Analytics Metrics");
        return null;
      }
    } catch (e, stack) {
      print("Error fetch Analytics Metrics: $e");
      print("Error fetch Analytics Report: $stack");
      Utils.toastMessage("An error occurred while fetch Analytics Metrics");
      return null;
    }
  }

}