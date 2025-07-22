import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../components/customSnackBar.dart';
import '../../../modules/profile/profile_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../app_exception.dart';
import '../local/local_config.dart';

class NetworkApiService {
  // static  Map<String, String> headers = {
  //    "Content-Type": "application/json",
  //    "Authorization": 'Bearer ${sp?.getString(LocalConfig.token)?.trim()}',
  //    "Connection": "Keep-Alive",
  //    "Keep-Alive": "timeout=5, max=1000",
  //  };

  Future<ProfileModel?> fetchProfileData() async {
    final url = Uri.parse(BhamasaApiConstant.getProfile);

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
      final response = await http.get(url, headers: headers);

      final jsonResponse = jsonDecode(response.body);
      final message = jsonResponse["message"];
      if (message == "ACCOUNT_INACTIVE") {
          sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        sp?.putString(LocalConfig.token, "SignIn");
        sp?.putBool(LocalConfig.token, false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.signin,
              (route) => false,
        );
        // Return early if needed
      } else
      if (response.statusCode == 200 && jsonResponse['status'] == true) {
        log("fetchProfileData response Body response 200 ${jsonResponse["data"]}");

        return ProfileModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to load profile");
        return null;
      }
    } catch (e) {
      print("Error fetching profile: $e");
      Utils.toastMessage("An error occurred while loading profile");
      return null;
    }
  }

  Future<ResponseHelper?> getGetApiResponse(String url, dynamic headers,
      {bool showMessage = false, Map<String, String>? params}) async {
    dynamic responseJson;
    try {
      final uri = Uri.parse(url);

      // Ensure params are not null before applying them
      final finalUri = params != null && params.isNotEmpty
          ? uri.replace(queryParameters: params)
          : uri;

      final response = await http
          .get(finalUri, headers: headers)
          .timeout(Duration(seconds: 15));
      log("${response.statusCode} in api services");
      responseJson = await validateResponse(response, showMessage, false);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    } catch (e) {
      log("API request error: $e");
    }
    return responseJson;
  }

  Future<ResponseHelper?> deleteApiResponse(
    String url,
    dynamic headers, {
    bool showMessage = true,
    dynamic params,
  }) async {
    dynamic responseJson;
    try {
      final response = await http
          .delete(
            Uri.parse(url).replace(queryParameters: params),
            headers: headers,
          )
          .timeout(const Duration(seconds: 15));
      responseJson = await validateResponse(response, showMessage, true);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }
  Future<ResponseHelper?> getPostApiResponse(
      String url, dynamic data, dynamic headers,
      {bool showMessage = false}) async {
    ResponseHelper? responseJson;
    try {
      http.Response response = await http
          .post(Uri.parse(url), body: jsonEncode(data), headers: headers)
          .timeout(const Duration(seconds: 15));

      responseJson = await validateResponse(response, showMessage, true);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    } catch (e, stacktrace) {
      print(
          "Error getPostApiResponse >>>>>>>> ${e.toString()} ${stacktrace.toString()}");
    }

    return responseJson;
  }

  // put api
  Future<ResponseHelper?> putApiResponse(
      String url, dynamic data, dynamic headers,
      {bool showMessage = false}) async {
    ResponseHelper? responseJson;

    try {
      http.Response response = await http
          .put(
            Uri.parse(url),
            body: jsonEncode(data),
            headers: headers,
          )
          .timeout(const Duration(seconds: 15));

      responseJson = await validateResponse(response, showMessage, true);
    } on SocketException {
      Utils.toastMessage("No Internet connection");
      throw FetchDataException('No Internet connection');
    } catch (e) {
      print("Error in putApiResponse >>>>>>>> ${e.toString()}");
    }
    print("PUT RESPONSE >>>>>>>> ${responseJson?.body?.toString() ?? ""}");
    return responseJson;
  }

  ///[check for valid response]
  Future<ResponseHelper> validateResponse(http.Response? response, bool showMessage, bool redMessage) async {
    if (response != null) {
      final jsonBody = jsonResponse(response.body);

      final message = checkMessage(jsonBody);
      switch (response.statusCode) {
        // case 400 :
        //   if(message == "ACCOUNT_INACTIVE" ) {
        //     Utils.toastMessage("Account InActive Or Deleted");
        //   }
        //   return ResponseHelper(jsonBody, checkMessage(jsonBody),
        //       jsonBody['token'], checkStatus(jsonBody['status']));
        case 200:
        case 201:
          log("Status Code  =====> ${jsonBody['status']}");

          if (jsonBody.containsKey("token")) {}
          if (checkStatus(jsonBody['status'])) {
            if (showMessage) {
              CustomSnackbar.greenShowSnackBar(
                  "", checkMessage(jsonBody) ?? "");
            }
          } else {
            log("redMessage3 =====> $redMessage");

            if (redMessage) {
              log("redMessage4 =====> $redMessage");
              CustomSnackbar.redShowSnackBar("", checkMessage(jsonBody) ?? "",
                  redMessage: redMessage);
            }
          }

          return ResponseHelper(jsonBody, checkMessage(jsonBody),
              jsonBody['token'], checkStatus(jsonBody['status']));

        default:
          log("redMessage2 =====> $redMessage");
          if (redMessage) {
            CustomSnackbar.redShowSnackBar("", checkMessage(jsonBody) ?? "",
                redMessage: redMessage);
          }

          return ResponseHelper(jsonBody, checkMessage(jsonBody), "",
              checkStatus(jsonBody['status']));
      }
    } else {
      return ResponseHelper(null, "response is empty", "", false);
    }
  }

  bool checkStatus(dynamic status) {
    if (status == true || status == 200 || status == 201) {
      return true;
    }
    if(status == 400){
      // final message = checkMessage(jsonBody);
      // log("this is message response $message");
      // ✅ Check for inactive account
      Utils.toastMessage("Your account is inactive. Please login again.");
      Navigator.pushNamedAndRemoveUntil(navKey.currentContext!, AppRoutes.signin, (route) => false,);
      return true;
    }
    if (status == 500) {
      Utils.toastMessage("Token Expired ! signin Again");
      return false;
    }
    return false;
  }

  dynamic jsonResponse(String? body) {
    if (body == null) {
      return;
    } else {
      return jsonDecode(body);
    }
  }

  String? checkMessage(dynamic body) {
    if (body.containsKey('errors') &&
        body['errors'] is List &&
        body['errors'].isNotEmpty) {
      return body['errors'][0]['message'];
    }

    if (!checkStatus(body['status'])) {
      if (body["data"] != null && body['data'].isNotEmpty) {
        if (body['data'].containsKey("error")) {
          return body["data"]["error"][0];
        } else {
          return body['message'];
        }
      } else {
        return body['message'];
      }
    } else {
      return body['message'];
    }
  }

  String getPrettyJSONString(jsonObject) {
    var encoder = const JsonEncoder.withIndent("     ");
    return encoder.convert(jsonObject);
  }
}

class ResponseHelper {
  dynamic body;
  dynamic status;
  String? message;
  String? token;

  ResponseHelper(this.body, this.message, this.token, this.status);
}
