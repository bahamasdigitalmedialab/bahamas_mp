import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:bahamas_connect/core/services/remote/thread_response.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';
import '../../../modules/access_forums/models/forum_model.dart';
import '../../../modules/access_forums/models/thread_list_model.dart';
import '../../../modules/access_forums/models/thread_with_comment_model.dart';
import '../../routes/routes.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import '../network/networkapiServices.dart';

class ForumRepository {

  Future<ResponseHelper?> createThread(dynamic data) async {
    final url = BhamasaApiConstant.editThread;

    // final Map<String, dynamic>data = {
    //   "content": commentId
    // };
       final token = sp?.getString(LocalConfig.token);



    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      ResponseHelper? response = await NetworkApiService().getPostApiResponse(url,
          data,headers, showMessage: false);
      return response;
    } catch (e) {
      print("error ocrurred while creating Thread $e");
      return ResponseHelper(null, "failed", token, "100");
      // rethrow;
    }
  }



  Future<ForumModel?> fetchForumList({int page = 1}) async {
    final url = Uri.parse(BhamasaApiConstant.accessFormList);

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
        return ForumModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to load forum list");
        return null;
      }
    } catch (e, stacked) {
      print("Error fetching forum list: $e");
      print("Error fetching forum list: $stacked");
      Utils.toastMessage("An error occurred while loading forum list");
      return null;
    }
  }

  Future<ThreadModel?> fetchThreadDetail(String threadId) async {
    final url = Uri.parse(BhamasaApiConstant.threadDetail + threadId);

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
        return ThreadModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to load threads Detail");
        return null;
      }
    } catch (e, stacked) {
      print("Error fetching threads Detail: $e");
      print("Error fetching threads Detail: $stacked");
      Utils.toastMessage("An error occurred while loading threads Detail");
      return null;
    }
  }

  Future<ThreadListModel?> fetchThreadList(String forumId) async {
    final url = Uri.parse(BhamasaApiConstant.threadList + forumId);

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
        return ThreadListModel.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(
            jsonResponse['message'] ?? "Failed to load thread list");
        return null;
      }
    } catch (e) {
      print("Error fetching thread list: $e");
      Utils.toastMessage("An error occurred while loading threads");
      return null;
    }
  }

  Future<ThreadWithCommentModel?> fetchThreadWithComments(
      String threadId) async {
    final url = Uri.parse(BhamasaApiConstant.threadWithComment + threadId);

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
        log("${response.statusCode} <== statusCode , ${jsonResponse['status']} ");

        return ThreadWithCommentModel.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(
        //     jsonResponse['message'] ?? "Failed to load thread details");
        return null;
      }
    } catch (e, stacked) {
      print("Error fetching thread with comments: $e");
      print("Error fetching thread with comments: $stacked");
      Utils.toastMessage("An error occurred while loading thread details");
      return null;
    }
  }

  Future<ThreadResponse?> commentOnThread(
      String threadId, String content) async {
    log("comment on threed repo");
    final url = Uri.parse(BhamasaApiConstant.commentOnThread);

    final Map<String, dynamic> data = {
      "content": content,
      "thread_id": threadId
    };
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
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(data),
      );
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
      if (response.statusCode == 200 ||
          jsonResponse['status'] == 200 ||
          jsonResponse['status'] == 201) {
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Edit Thread");
        return null;
      }
    } catch (e) {
      print("Error editing Thead: $e");
      Utils.toastMessage("An error occurred while Editing Thread");
      return null;
    }
  }

  Future<ThreadResponse?> deleteComment(
    String commentId,
  ) async {
    final url = Uri.parse(BhamasaApiConstant.deleteComment + commentId);

    // final Map<String, dynamic>data = {
    //   "content": commentId
    // };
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
      final response = await http.post(
        url,
        headers: headers,
      );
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
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to Edit Thread");
        return null;
      }
    } catch (e) {
      print("Error editing Thead: $e");
      Utils.toastMessage("An error occurred while Editing Thread");
      return null;
    }
  }

  Future<ThreadResponse?> editComment(
      String commentId, String threadId, String content) async {
    final url = Uri.parse(BhamasaApiConstant.editComment + commentId);

    final Map<String, dynamic> data = {
      "content": content,
      "thread_id": threadId
    };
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
      final response =
          await http.post(url, headers: headers, body: jsonEncode(data));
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
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to Edit Thread");
        return null;
      }
    } catch (e) {
      print("Error editing comment: $e");
      Utils.toastMessage("An error occurred while Editing comment0");
      return null;
    }
  }

  //thread Section
  Future<ThreadResponse?> editThread(
      String threadId, String title, String content) async {
    final url = Uri.parse(BhamasaApiConstant.editThread + threadId);

    final Map<String, dynamic> data = {"title": title, "content": content};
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
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(data),
      );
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
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        // Utils.toastMessage(jsonResponse['message'] ?? "Failed to Edit Thread");
        return ThreadResponse.fromJson(jsonResponse);
      }
    } catch (e) {
      print("Error editing Thread: $e");
      // Utils.toastMessage("An error occurred while Editing Thread");
      return null;
    }
  }

  Future<ThreadResponse?> deleteThread(String threadId) async {
    final url = Uri.parse(BhamasaApiConstant.deleteThread + threadId);

    // final Map<String, dynamic>data = {
    //   "title": title, "content": content
    // };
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
      final response = await http.post(
        url,
        headers: headers,
      );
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
        return ThreadResponse.fromJson(jsonResponse);
      } else {
        Utils.toastMessage(jsonResponse['message'] ?? "Failed to Edit Thread");
        return null;
      }
    } catch (e) {
      print("Error editing Thead: $e");
      Utils.toastMessage("An error occurred while Editing Thread");
      return null;
    }
  }
}
