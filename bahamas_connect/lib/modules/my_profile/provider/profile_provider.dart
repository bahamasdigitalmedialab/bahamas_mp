// profile_provider.dart
import 'dart:developer';

import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/modules/profile/profile_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/services/network/networkapiServices.dart';
import '../../../main.dart';


class ProfileProvider with ChangeNotifier {
  ProfileModel? _profile;

  ProfileModel? get profile => _profile;
  String? _mpId;

  String? get mpId => _mpId;
  TextEditingController fullNameCController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();
  String? areaName;
  List areaNameList = ["Jaipur", "Nagour", "Ajmer"];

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
  Future<void> getImageCamera(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      imagePath = image;
      notifyListeners();
    }
  }

  Future<void> getImageGallery(BuildContext context) async {
    Navigator.of(context).pop();
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint("image >>>>>>>>>>>> : $image");
    if (image != null) {
      imagePath = image;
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
      sp?.putString(LocalConfig.mpId , result.data.id);
    log('This is Mp\'s id ${result.data.id}');

      notifyListeners();
    }
  }
  Future<bool> validateJWT() async {
    final result = await NetworkApiService().fetchProfileData();
log("profile JWT token provider ==> $result");
    if (result != null && result.statusText == "JWT_EXPIRED") {
      log("JWT Token Expired");
      return false;
      // Navigator.pushNamedAndRemoveUntil(
      //   navKey.currentContext!,
      //   // navKey.currentContext!,
      //   AppRoutes.signin,
      //       (route) => false,
      // );
    }else if(result != null && result.statusText == "ProfileGet"){
      log("JWT Token validated");
return true;
      // Navigator.pushNamedAndRemoveUntil(
      //   navKey.currentContext!,
      //   // navKey.currentContext!,
      //   AppRoutes.dashboard,
      //       (route) => false,
      // );
    }
    return false;
  }
}