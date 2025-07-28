import 'dart:convert';

import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/services/repository/auth_repository.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/access_bill_proposed/models/bill_proposal_list_model.dart';
import '../../../modules/access_bill_proposed/models/proposal_detail_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import 'package:flutter/material.dart';
class ProposalRepo {
  Future<BillProposalModel?> proposalList() async {
    final url = Uri.parse(BhamasaApiConstant.billProposalList);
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
        return BillProposalModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to fetch Bill Proposal List");
        return null;
      }
    } catch (e) {
      print("Error fetch Bill Proposal List: $e");
      Utils.toastMessage("An error occurred while fetch Bill Proposal List");
      return null;
    }
  }

  Future<BillProposalDetailModel?> proposalDetail(String id) async {
    final url = Uri.parse(BhamasaApiConstant.billProposalDetail + id);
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
        return BillProposalDetailModel.fromJson(jsonResponse);
      }
      // else {
      //   Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch Bill Proposal Detail");
      //   return null;
      // }
    } catch (e, stacked) {
      print("Error fetch Bill Proposal Detail: $e");
      print("Error fetch Bill Proposal Detail: $stacked");
      Utils.toastMessage("An error occurred while fetch Bill Proposal Detail");
      return null;
    }
  }

  Future<http.Response?> changeProposalStatus(String id, String stageName,
      [String? comment]) async {
    final url = Uri.parse(BhamasaApiConstant.changeProposalStatus + id);
       final token = sp?.getString(LocalConfig.token);
    Map<String, String> data = {"stage": stageName, "comment": comment ?? ""};

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
      final response =
          await http.post(url, headers: headers, body: jsonEncode(data));
      final jsonResponse = jsonDecode(response.body);
      print(jsonResponse);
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
        return response;
      }
      // else {
      //   Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch Bill Proposal Detail");
      //   return null;
      // }
    } catch (e, stacked) {
      print("Error changing proposals status: $e");
      print("Error changing proposals status: $stacked");
      Utils.toastMessage("An error occurred while changing proposals status");
      return null;
    }
  }

  Future<ApiResponse?> assignProposal(
      String proposalId, String memberId) async {
    final url = Uri.parse(BhamasaApiConstant.assignProposal + proposalId);
       final token = sp?.getString(LocalConfig.token);
    Map<String, dynamic> data = {
      "assign_to": memberId,
    };

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      // final response1 = await apiServices.getGetApiResponse(url1, headers);
      // log("this is new response ==> ${response1?.body}");
      final response =
          await http.post(url, headers: headers, body: jsonEncode(data));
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
      }
      // else {
      //   Utils.toastMessage(jsonResponse['message'] ?? "Failed to fetch Bill Proposal Detail");
      //   return null;
      // }
    } catch (e, stacked) {
      print("Error assigning Proposal: $e");
      print("Error assigning Proposal: $stacked");
      Utils.toastMessage("An error occurred while assigning Proposal");
      return null;
    }
  }
}
