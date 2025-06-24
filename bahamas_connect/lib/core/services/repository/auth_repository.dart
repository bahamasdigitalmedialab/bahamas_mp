import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/core/services/network/networkapiServices.dart';
import 'package:bahamas_connect/modules/authentication/provider/authentication_provider.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../main.dart';
import '../../utils/api_constants.dart';
import '../../utils/utils.dart';
import '../local/local_config.dart';
import '../remote/auth_response.dart';
class AuthRepository{
final NetworkApiService apiService =NetworkApiService();
final authProvider = AuthenticationProvider();
// dynamic data, dynamic headers
  //Login
   Future<AuthResponse> login(String email, String password) async {
final url = BhamasaApiConstant.login;
     final Map<String, dynamic>data = {
       "email": email, "password": password
     };

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    ) ;
    if (response.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to login");
    }
  }
   Future<AuthResponse> setPassword(String email, String password) async {
final url = BhamasaApiConstant.resetPassword;
     final Map<String, dynamic>data = {
       "email": email, "password": password
     };

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    ) ;
    if (response.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to reset Password");
    }
  }
   Future<ApiResponse> changePassword(String oldPassword, String newPassword) async {
                          final url = BhamasaApiConstant.changePassword;
                               final Map<String, dynamic>data = {
                                 "old_password": oldPassword, "new_password": newPassword
                               };
                          final sp = await SharedPreferences.getInstance();
                          final token = sp.getString(LocalConfig.token);
                          final headers = {
                            "Content-Type": "application/json",
                            "Authorization": "Bearer $token",
                          };
                              final response = await http.post(
                                Uri.parse(url),
                                headers: headers,
                                body: jsonEncode(data),
                              ) ;
                              if (response.statusCode == 200) {
                                return ApiResponse.fromJson(jsonDecode(response.body));
                              } else {
                                return ApiResponse.fromJson(jsonDecode(response.body));

                                // throw Exception("Failed to Change Password");
    }
  }

   Future<AuthResponse> sendOtp(String email ,String useFor ) async {
final url = BhamasaApiConstant.sendOtpApi;
     final Map<String, dynamic>data = {
       "email": email, "use_for": useFor,
     };

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    ) ;
    if (response.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to send OTP");
    }
  }
   Future<AuthResponse> verifyOtp(String email ,String useFor,int otp ) async {
final url = BhamasaApiConstant.verifyOtpApi;
     final Map<String, dynamic>data = {
       "email": email, "use_for": useFor, "otp" : otp
     };

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    ) ;
    if (response.statusCode == 200) {
      return AuthResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to login");
    }
  }

//send otp
// network_api_service.dart

  Future<ApiResponse> updateProfileImage(File imageFile) async {
     final authProvider = AuthenticationProvider();
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(BhamasaApiConstant.uploadImage),
      );

      // Add headers
      request.headers.addAll({
        "Content-Type": "multipart/form-data",
        "Connection": "Keep-Alive",
      });

      // Add the image file
      request.files.add(await http.MultipartFile.fromPath(
        'file', // should match API's expected field name
        imageFile.path,
      ));

      // Add the 'type' field (if needed)
      request.fields['type'] = 'image';

      // Send request
      final response = await request.send();
      final responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonRes = json.decode(responseData);

        // ✅ Extract image URL from result array
        final String? imageUrl = (jsonRes['result'] as List).isNotEmpty
            ? jsonRes['result'][0]
            : null;
        log("this is log ${response.statusCode.toString() } $imageUrl");
        if (jsonRes['status'] == true && imageUrl != null) {
          // ✅ Update the provider with the uploaded image URL
          // context.read<AuthenticationProvider>().setUploadedImageUrl(imageUrl);
          sp?.putString(LocalConfig.uploadGovernmentID, imageUrl);

// authProvider.setUploadedImageUrl(imageUrl);
          return ApiResponse.fromJson({
            'status': true,
            'message': jsonRes['message'] ?? 'Image updated successfully',
          });
        } else {
          return ApiResponse.fromJson({
            'status': false,
            'message': jsonRes['message'] ?? 'Image upload failed',
          });
        }
      } else {
        final jsonRes = json.decode(responseData);
        return ApiResponse.fromJson({
          'status': false,
          'message': jsonRes['message'] ?? 'Image update failed',
        });
      }
    } catch (e) {
      return ApiResponse.fromJson({
        'status': false,
        'message': 'Network error: $e',
      });
    }
  }
//SignUp
Future<AuthResponse> signUp(String name, String email , String constituency, String image , String password) async {  if (email.isEmpty) {
    Utils.toastMessage("Please enter your email");
    // return;
  }
  final Map<String, dynamic>data = {
    "name": name,
    "email": email,
    "constituency_id": constituency,
    "government_image": image,
    "password": password,
  };
log("signup authrepo called");
  final url = BhamasaApiConstant.register;
  final apiService = NetworkApiService();
  final response = await http.post(
    Uri.parse(url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(data),
  ) ;
  if (response.statusCode == 200) {

    return AuthResponse.fromJson(jsonDecode(response.body));
  } else {
    throw Exception("Failed to login");
  }

}
}
class ApiResponse {
  final dynamic status;
  final dynamic statusText;
  final dynamic user;
  final String? message;

  ApiResponse({required this.status, this.user,this.statusText, this.message});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'],
      statusText: json['statusText'],
      user: json['token'],
      message: json['message'],
    );
  }
}