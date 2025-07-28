import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_connect/core/services/network/networkapiServices.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/mp_team/mp_team_list_model.dart';
import '../../../modules/mp_team/provider/mp_team_add_edit_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import '../remote/mp_team_response.dart';
import 'package:flutter/material.dart';
class MpteamRepo {
  Future<MpTeamListModel?> fetchMpTeamList() async {
    final url = Uri.parse(BhamasaApiConstant.mpTeamList);
    // final url1 = BhamasaApiConstant.mpTeamList;
    // final apiServices = NetworkApiService();
    // final sp = await SharedPreferences.getInstance();
    final token =
        sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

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
        final res = MpTeamListModel.fromJson(jsonResponse).statusText;
        // log("$res fetchMpTeamList called ==> Token $token");
        return MpTeamListModel.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(
        //     jsonResponse['message'] ?? "Failed to load MP team list");
        return null;
      }
    } catch (e) {
      print("Error fetching MP team list: $e");
      Utils.toastMessage("An error occurred while loading MP team list");
      return null;
    }
  }

  Future<DeleteTeamMemberResponse?> addMpTeamMember(
      MpTeamAddEditModel model) async {
       final token = sp?.getString(LocalConfig.token);
    final mpid = sp?.getString(LocalConfig.mpId);
    final url = Uri.parse(BhamasaApiConstant.addEditMpTeam);
    log("this is add api Endpoint $url");

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(model.toJson()),
      );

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
      if (response.statusCode == 201 ||
          response.statusCode == 200 && jsonResponse["status"] == true) {
        Utils.greentoastMessage(jsonResponse["message"] ?? "Success");
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse["message"] ?? "Failed to save member");
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("Error adding MP team member: $e");
      Utils.toastMessage("An error occurred");
    }
    return null;
  }

  Future<DeleteTeamMemberResponse?> editMpTeamMember(
      MpTeamAddEditModel model, dynamic memberId) async {
       final token = sp?.getString(LocalConfig.token);
    // final mpid = sp.getString(LocalConfig.mpId);
    final url = Uri.parse(BhamasaApiConstant.addEditMpTeam + memberId);
    log("this is edit api Endpoint $url");

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }
    // final Map<String, dynamic>data = {
    //   "email": email, "name": name, "roles" : [
    //     'Forum Manager'
    //   ]
    // };
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.post(url,
          headers: headers, body: jsonEncode(model.toJson())
          // body: jsonEncode(model.toJson()),
          );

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
      if (response.statusCode == 200 && jsonResponse["status"] == true) {
        // Utils.toastMessage(jsonResponse["message"] ?? "Success");
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse["message"] ?? "Failed to save member");
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("Error editing MP team member: $e");
      Utils.toastMessage("An error occurred");
    }
    return null;
  }

  Future<DeleteTeamMemberResponse?> deleteMpTeamMember(dynamic memberId) async {
    final url = Uri.parse(BhamasaApiConstant.deleteMpTeamMember + memberId);
    log("this is deleteMpmember url ==> $url");
    // final sp = await SharedPreferences.getInstance();
    final token =
        sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.put(url, headers: headers);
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
      if (response.statusCode == 200 || response.statusCode == 201) {
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to delete mp team Member");
      }
    } catch (e) {
      print("Error fetching MP team list: $e");
      Utils.toastMessage("An error occurred while deleting mp team Member");
    }
    return null;
  }

  Future<DeleteTeamMemberResponse?> memberStatusChange(dynamic memberId) async {
    final url = Uri.parse(BhamasaApiConstant.memberStatusChange + memberId);
    log("this is memberStatusChange url ==> $url");
    // final sp = await SharedPreferences.getInstance();
    final token =
        sp?.getString(LocalConfig.token); // Make sure token is saved correctly

    if (token == null || token.isEmpty) {
      Utils.toastMessage("Authentication token not found");
      return null;
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.put(url, headers: headers);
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
      if (response.statusCode == 200) {
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to change member status");
      }
    } catch (e) {
      print("Error changing member status: $e");
      Utils.toastMessage("An error occurred while changing member status");
    }
    return null;
  }

  Future<DeleteTeamMemberResponse?> addEditMember(dynamic mpId) async {
    final url = Uri.parse(BhamasaApiConstant.memberStatusChange + mpId);
    log("this is memberStatusChange url ==> $url");
    // final sp = await SharedPreferences.getInstance();
    final token =
        sp?.getString(LocalConfig.token); // Make sure token is saved correctly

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
         Utils.toastMessage("Inactive Account - Please Login Again"); sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200) {
        return DeleteTeamMemberResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to change member status");
      }
    } catch (e) {
      print("Error changing member status: $e");
      Utils.toastMessage("An error occurred while changing member status");
    }
    return null;
  }
}
