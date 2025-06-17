import 'dart:convert';
import 'dart:developer';

import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/utils/utils.dart';
import 'package:bahamas_connect/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/services/repository/auth_repository.dart';
import '../../authentication/biometric/biometric_config.dart';

class ChangePasswordProvider extends ChangeNotifier {
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordContoller = TextEditingController();
  TextEditingController reEnterNewPassController = TextEditingController();


  bool isCurrentPassStatus = true;
  bool isNewPassStatus = true;
  bool isReEnterNewPassStatus = true;
  changeCurrentPassStatus() {
    isCurrentPassStatus = !isCurrentPassStatus;
    notifyListeners();
  }

  changeNewPassStatus() {
    isNewPassStatus = !isNewPassStatus;
    notifyListeners();
  }

  changeReEnterNewPassStatus() {
    isReEnterNewPassStatus = !isReEnterNewPassStatus;
    notifyListeners();
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  clearControllers(){
    // oldPasswordController.text = "";
    // newPasswordContoller.text = "";
    // reEnterNewPassController.text = "";
    oldPasswordController.clear();
    newPasswordContoller.clear();
    reEnterNewPassController.clear();
    notifyListeners();
  }
  Future<void> changePassword() async {

    final oldpasswordValue = oldPasswordController.text;
    final newPasswordValue = newPasswordContoller.text;

    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    setLoading(true);




      log("$oldpasswordValue $newPasswordValue");
      final response = await authRepo.changePassword(oldpasswordValue,newPasswordValue);
      // final jsonResponse = jsonDecode(response.);
      if (response.status == 200 && response.statusText == "SUCCESS") {

        setLoading(false);
Utils.greentoastMessage(response.message ?? "Password Succussfully Changed");
        clearControllers();
        Navigator.popAndPushNamed(navKey.currentContext!, AppRoutes.dashboard);

      } else {
        // Show error dialog
        Utils.toastMessage(response.message ?? "Error Changing Password");
        // _showErrorDialog(context, "Else Login Failed", response.message);
      }
    setLoading(false);
      notifyListeners();

  }

}