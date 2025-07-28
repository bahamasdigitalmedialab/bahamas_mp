import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/modules/authentication/biometric/biometric_config.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../components/customSnackBar.dart';
import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/services/remote/auth_response.dart';
import '../../../core/services/repository/auth_repository.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';

class LoginProvider extends ChangeNotifier {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  bool isLoggedIn = false;
  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }

  void setLoggedIn(bool status) {
    isLoggedIn = status;
    notifyListeners();
  }

// handles password visibility
  bool isPasswordVisible = false;
  bool isPasswordObscured = true;

  void togglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    notifyListeners();
  }

  bool tcPP = false;
  void agreeTermsCPP() {
    tcPP = !tcPP;
    log("tcPP:$tcPP");
    notifyListeners();
  }
  bool? isremembered = false;
  bool? isRememberMeChecked = sp?.getBool(LocalConfig.isRememberMeChecked);
  void toggleRememberMe(bool value) {
    sp?.putBool(LocalConfig.isRememberMeChecked, value);
    notifyListeners();
  }
  late List<String> _userRoles = [];
  List<String> get userRoles => _userRoles;
  setUserRoles(List<String> value) {
    _userRoles = value;
    notifyListeners();
  }

//Set remember me Credentials
  Future<void> rememberCred() async {
    final prefs = await SharedPreferences.getInstance();
    final email = emailController.text;
    final password = passwordController.text;
    await prefs.setString(LocalConfig.rememberEmail, email);
    await prefs.setString(LocalConfig.rememberPassword, password);
  }

  //Clear Remember me Credentials
  Future<void> clearRememberCred() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(LocalConfig.rememberEmail, "");
    await prefs.setString(LocalConfig.rememberPassword, "");
  }
  //get stored Remember me Credentials
  // Future<void> getRememberCred() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   // final email = emailController.text;
  //   // final password = passwordController.text;
  //   log("this is remember email ${prefs.getString(LocalConfig.rememberEmail)}");
  //   log("this is remember password ${prefs.getString(LocalConfig.rememberPassword)}");
  // }
  Future<void> saveUserToFirestore(User user, String fcmToken) async {
    log("save to firestore called");
    FirebaseFirestore.instance.collection('users').doc(user.id).set({
      'uid': user.id,
      'name': user.name,
      'email': user.email,
      'image': user.image,
      'type': user.type,
      'fcmToken': fcmToken,
      'isOnline': false,
      'lastActive': FieldValue.serverTimestamp(),
    });
  }
  platformType() {
    if(Platform.isAndroid){
      return "android";
    }else if(Platform.isIOS){
      return "ios";
    }
  }
  Future<void> login(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final fcmtoken = sp?.getString(LocalConfig.fcmToken) ?? "";
    setLoading(true);
    notifyListeners();
    final AuthRepository authRepo = AuthRepository();
    final email = emailController.text;
    final password = passwordController.text;
    final plateform = platformType();
    try {
      log("$email $password");
      final Map<String, dynamic> data = {
        "email": email,
        "password": password,
        "device_token" : fcmtoken,
        "device_type" : plateform
      };
      final response = await authRepo.login(data);
      if (response.status) {
        // log("${response.token} in login provider");
        sp?.putString(LocalConfig.token, response.token ?? "");
        sp?.putString(LocalConfig.rememberEmail, email);
        sp?.putString(LocalConfig.rememberPassword, password);
        sp?.putString(
            LocalConfig.constituencyId, response.user?.constituencyId ?? "");
        sp?.putString(LocalConfig.userId, response.user?.id ?? "");
        setLoading(false);
        notifyListeners();
        log("account approve status is ${response.user?.approveStatus == "pending"}");
        if (response.user?.approveStatus == "pending") {
          Utils.greentoastMessage(
            "Your Account Approval status is Pending",
          );
          // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval status is Pending");
        } else if (response.user?.approveStatus == "deny") {
          Utils.greentoastMessage(
            "Your Account Approval is Denied",
          );

          // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval is Denied");
        } else if (response.user?.approveStatus == "approve") {
          // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account is Approved");
          log("account Approval ==> Account is Approved");
          setUserRoles(response.user!.roles);
          Future<void> saveStringList(List<String> list) async {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setStringList(LocalConfig.roles, list);
          }

          saveStringList(response.user!.roles);
          final User = response.user;

// await sp?.putStringList(LocalConfig.roles, response.user!.roles);
// final dynamic roles = sp?.getStringList(LocalConfig.roles);
// log(roles[1]);
          // userRoles = response.user!.roles;

          sp?.putString(LocalConfig.loginType, response.user!.type);
          await saveUserToFirestore(User!, fcmtoken);

          emailController.clear();
          passwordController.clear();

          Navigator.pushReplacementNamed(
            navKey.currentContext!,
            AppRoutes.dashboard,
            // (route) => false,
          );
        }
        return;
      } else {
        // Show error dialog
        Utils.toastMessage(response.message);
        // CustomSnackbar.redShowSnackBar("Error", response.message);
        // _showErrorDialog(context, "Else Login Failed", response.message);
      }
    } catch (e, stacked) {
      log("this stacked error ==> $stacked");
      Utils.toastMessage(e.toString());
      // CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
      // _showErrorDialog(context, "Catch Error", e.toString());
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  void _showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: Navigator.of(context).pop,
            child: const Text("OK"),
          )
        ],
      ),
    );
  }
}
