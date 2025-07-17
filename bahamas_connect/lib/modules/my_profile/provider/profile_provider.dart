// profile_provider.dart
import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/core/services/repository/profile_repository.dart';
import 'package:bahamas_connect/modules/profile/profile_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../../core/services/network/networkapiServices.dart';
import '../../../core/services/remote/thread_response.dart';
import '../../../core/services/repository/auth_repository.dart';
import '../../../core/utils/api_constants.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';
import '../../authentication/biometric/biometric_config.dart';
import '../../authentication/biometric/biometric_helper.dart';
import '../../authentication/provider/authentication_provider.dart';

class ProfileProvider with ChangeNotifier {
  ProfileModel? _profile;
  TimeOfDay selectedTime = const TimeOfDay(hour: 18, minute: 0); // 06:00 AM
  TimeOfDay workInSelected = const TimeOfDay(hour: 09, minute: 0); // 10:00 AM
  setInTime(String value) {
    workInController.text = value;
    notifyListeners();
  }

  setOutTime(String value) {
    workOutController.text = value;
    workOut = value;
    notifyListeners();
  }

  ProfileModel? get profile => _profile;
  String? _mpId;

  String? get mpId => _mpId;

  String bio = "";
  String countryCode = "+1242";
  String workIn = "";
  String workOut = "";
  // String get workOutTime => workOut;
  String profileImage = "";

  // late String originalBio;
  // late String originalWorkIn;
  // late String originalWorkOut;
  // late String originalMobileNumber;
  // late String originalCountryCode;
  setProfileFields() {
    // bioController.text = "";
    // originalBio = profile?.data.bio ?? "";
    // originalWorkIn = profile?.data.working_in ?? "";
    // originalWorkOut = profile?.data.working_out ?? "";
    // originalMobileNumber = profile?.data.mobileNumber ?? "";
    // originalCountryCode = profile?.data.countryCode ?? "";
    bioController.text = _profile!.data.bio ?? "";
    fullNameCController.text = _profile?.data.name ?? "N/a";
    emailController.text = _profile?.data.email ?? "N/a";
    phoneNumberController.text = _profile?.data.mobileNumber ?? "";
    governmentID = _profile?.data.governmentID ?? "";
    workInController.text = _profile?.data.working_in ?? "";
    countryCodeController.text = _profile?.data.countryCode ?? "";
    workOutController.text = _profile?.data.working_out ?? "";
    countryCode = _profile?.data.countryCode ?? "";
    // workIn = _profile?.data.working_in  ?? "";
    // workOut = _profile?.data.working_out  ?? "";
    profileImage = _profile?.data.image ?? "";
    notifyListeners();
  }

  TextEditingController fullNameCController = TextEditingController();
  TextEditingController workInController = TextEditingController();
  TextEditingController workOutController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();
  String? governmentID;
  String? areaName;
  List areaNameList = ["Jaipur", "Nagour", "Ajmer"];
  setCountryCode(String countryCode) {
    countryCodeController.text = countryCode;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> updateProfile(BuildContext context) async {
    final Map<String, dynamic> updateData = {};
    // setProfileFields();
    if (fullNameCController.text.isEmpty) {
      Utils.toastMessage("please Enter Your Full Name");
    } else if (emailController.text.isEmpty) {
      Utils.toastMessage("please Enter Your Email");
    } else if (bioController.text.isEmpty) {
      Utils.toastMessage("please Enter Bio");
    } else if (countryCodeController.text.isEmpty) {
      Utils.toastMessage("please Select Your Country Code");
    } else if (phoneNumberController.text.isEmpty) {
      Utils.toastMessage("please Enter Your Mobile Number");
    } else if (workInController.text.isEmpty) {
      Utils.toastMessage("please Select WorkIn Time");
    } else if (workOutController.text.isEmpty) {
      Utils.toastMessage("please Select WorkOut Time");
    } else {
      setLoading(true);
      Map<String, dynamic> data = {
        "name" : fullNameCController.text.trim(),
        "bio": bioController.text.trim(),
        "working_in": workInController.text.trim(),
        "working_out": workOutController.text.trim(),
        "mobile_number": phoneNumberController.text.trim(),
        "country_code": countryCodeController.text,
      };
      final result = await ProfileRepo().updateProfile(data);
      if (result != null && result.status) {
        setLoading(false);
        Utils.greentoastMessage("Profile Updated Successfully");
        fetchProfile();
        notifyListeners();
        Navigator.pop(context);
      } else {
        Utils.toastMessage("error updating Profile");
        // setLoading(false);
        setLoading(false);
      }
      notifyListeners();
    }
  }
  Future<void> updateUserToFirestore(String image) async {
    log("save to firestore called");
    final userId = sp?.getString(LocalConfig.userId);
    log("this is instance ${FirebaseFirestore.instance.collection('users')}");
    FirebaseFirestore.instance.collection('users').doc(userId).update({
      'image': image,
    });
  }
  Future<void> updateProfileImage(String imageUrl) async {
    setLoading(true);
    Map<String, dynamic> data = {
      "image": imageUrl,
    };
    final result = await ProfileRepo().updateProfile(data);
    if (result != null && result.status) {
      setLoading(false);
      updateUserToFirestore(imageUrl);
      Utils.greentoastMessage("Profile Image Updated Successfully");
      // Navigator.pop(navKey.currentContext!);
      fetchProfile();
      notifyListeners();
    } else {
      Utils.toastMessage("error updating Profile Image");
      // setLoading(false);
      setLoading(false);
    }
    notifyListeners();
  }

  void selectArea(String area) {
    areaName = area;
    notifyListeners();
  }

  bool isNotification = true;
  void updateNotification(bool notificationStatus) {
    isNotification = notificationStatus;
    notifyListeners();
  }

  // image picker handle
  XFile? imagePath;
  XFile? uploadImagePath;

  Future<ApiResponse> uploadProfileImage(File imageFile) async {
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
      request.fields['type'] = 'image'; // Send request
      final response = await request.send();
      final responseData = await response.stream.bytesToString();
      if (response.statusCode == 200) {
        final jsonRes = json.decode(responseData);
        // ✅ Extract image URL from result array
        final String? imageUrl = (jsonRes['result'] as List).isNotEmpty
            ? jsonRes['result'][0]
            : null;
        log("this is log ${response.statusCode.toString()} $imageUrl");
        if (jsonRes['status'] == true && imageUrl != null) {
          // ✅ Update the provider with the uploaded image URL
          // context.read<AuthenticationProvider>().setUploadedImageUrl(imageUrl);
          sp?.putString(LocalConfig.profileImage, imageUrl);
          final profileImage = sp?.getString(LocalConfig.profileImage);
          updateProfileImage(profileImage);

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

  Future<void> getImageGallery(BuildContext context) async {
    // Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      imagePath = image;
      final file = File(image.path);
      uploadProfileImage(file);
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }

  Future<void> getImageCamera(BuildContext context) async {
    // Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      imagePath = image;
      final file = File(image.path);
      uploadProfileImage(file);
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }

  Future<void> getUploadGallery(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      uploadImagePath = image;
      debugPrint("image pick >>>>>>>>>>>>>>> $imagePath");
      notifyListeners();
    }
  }

  void clearImage() {
    imagePath = null;
    notifyListeners();
  }

  Future<void> fetchProfile() async {
    final result = await NetworkApiService().fetchProfileData();
    log("fetchprofile provider ==> $result");

    if (result != null && result.status) {
      _profile = result;
      sp?.putString(LocalConfig.mpId, result.data.id);
      log('This is Mp\'s id ${result.data.id}');

      notifyListeners();
    }
  }

  Future<bool> validateJWT() async {
    final result = await NetworkApiService().fetchProfileData();
    log("profile JWT token provider ==> ${result?.message}");
    if (result != null && result.message == "JWT_EXPIRED") {
      log("JWT Token Expired");

      Navigator.pushNamedAndRemoveUntil(
        navKey.currentState!.context,
        // navKey.currentContext!,
        AppRoutes.signin,
        (route) => false,
      );
    } else if (result != null && result.message == "ProfileGet") {
      log("JWT Token validated && ${result.status}");
// return true;
    await authBioCheck();
      // return false;


    }
    return true;
  }
}
Future<void> authBioCheck() async {


  final prefs = await SharedPreferences.getInstance();
  final biometricHelper = BiometricHelper();
  final canBio = await biometricHelper.canAuthenticate();
  final bool? isBiometric = prefs.getBool(BiometricConfig.isBiometricEnabled);

  if (canBio) {
    log('Biometric available and enabled');
    final isAuthenticated = await biometricHelper.authenticate();

    if (!isAuthenticated) {
      log('Biometric failed');
      Navigator.pushNamedAndRemoveUntil(
        navKey.currentState!.context,
        AppRoutes.signin,
            (route) => false,
      );
    }else {
      log('Biometric Done');

    Navigator.pushNamedAndRemoveUntil(
      navKey.currentState!.context,
      // navKey.currentContext!,
      AppRoutes.dashboard,
          (route) => false,
    );}
  }
  else {
    // log('Navigating to dashboard');
    Navigator.pushNamedAndRemoveUntil(
      navKey.currentState!.context,
      // navKey.currentContext!,
      AppRoutes.dashboard,
          (route) => false,
    );
    // Navigator.pushNamedAndRemoveUntil(
    //   NavigatorService.navigatorKey.currentContext!,
    //   AppRoutes.dashboard,
    //       (route) => false,
    // );

  }

  // Auth passed or biometric disabled



}
