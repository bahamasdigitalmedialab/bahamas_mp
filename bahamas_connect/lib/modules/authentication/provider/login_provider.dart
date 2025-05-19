import 'dart:developer';

import 'package:bahamas_connect/modules/authentication/biometric/biometric_config.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../components/customSnackBar.dart';
import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/services/repository/auth_repository.dart';
import '../../../main.dart';

class LoginProvider extends ChangeNotifier{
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
//Set remember me Credentials
  Future<void> rememberCred() async {
    final prefs = await SharedPreferences.getInstance();
    final email = emailController.text;
    final password = passwordController.text;
    await prefs.setString(LocalConfig.rememberEmail,email);
    await prefs.setString(LocalConfig.rememberPassword,password);
  }
  //Clear Remember me Credentials
  Future<void> clearRememberCred() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(LocalConfig.rememberEmail,"");
    await prefs.setString(LocalConfig.rememberPassword,"");
  }
  //get stored Remember me Credentials
  Future<void> getRememberCred() async {
    final prefs = await SharedPreferences.getInstance();
    // final email = emailController.text;
    // final password = passwordController.text;
     log("this is remember email ${prefs.getString(LocalConfig.rememberEmail)}");
     log("this is remember password ${prefs.getString(LocalConfig.rememberPassword)}");

  }

  Future<void> login(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);

    setLoading(true);
    notifyListeners();
    final AuthRepository authRepo = AuthRepository();
    final email = emailController.text;
    final password = passwordController.text;

    try {
      log("$email $password");
      final response = await authRepo.login(email,password);

      if (response.status) {
        log("${response.token} in login provider");
        sp?.putString(LocalConfig.token, response.token ?? "");
        sp?.putString(LocalConfig.rememberEmail, email);
        sp?.putString(LocalConfig.rememberPassword, password);
        setLoading(false);
        notifyListeners();
        log("account approve status is ${response.user?.approveStatus == "pending"}");
        if(response.user?.approveStatus == "pending"){

          CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval status is Pending");

        }else if(response.user?.approveStatus == "deny"){
          CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval is Denied");

        }else if(response.user?.approveStatus == "approve"){
          // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account is Approved");

log("account Approval ==> Account is Approved");
          await Navigator.pushNamedAndRemoveUntil(
            navKey.currentContext!,
            AppRoutes.dashboard,
                (route) => false,
          );
        }
        return;
      } else {
        // Show error dialog
        CustomSnackbar.redShowSnackBar("Error", response.message);

        // _showErrorDialog(context, "Else Login Failed", response.message);
      }
    } catch (e) {
      CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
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