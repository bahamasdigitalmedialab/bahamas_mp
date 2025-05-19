import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../components/Bahamas_modal.dart';
import '../../../components/customSnackBar.dart';
import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/services/repository/auth_repository.dart';
import '../../../core/utils/api_constants.dart';
import '../../../main.dart';
import '../biometric/biometric_config.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool tcPP = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final uploadImageController = TextEditingController();
  final constituencyController = TextEditingController();
  // Map<String, String> headers = {
  //   "Content-Type": "application/json",
  //   "Authorization": 'Bearer ' ?? "",
  //   "Connection": "Keep-Alive",
  //   "Keep-Alive": "timeout=5, max=1000",
  // };
  // final authRepo = AuthRepository();
  String uploadedImageUrl = "";

  // String? get uploadedImageUrl => uploadedImageUrl;

  Future<void> setUploadedImageUrl(String url) async {

    // sp?.setString(LocalConfig.uploadGovernmentID, LocalConfig.uploadGovernmentID,);
    sp?.putString(LocalConfig.uploadGovernmentID, LocalConfig.uploadGovernmentID,);
    uploadedImageUrl = url;
    notifyListeners();
    log("this is setUploadedImageUrl $uploadedImageUrl");
  }
  String userForValue = "SignUp";
  void setUseForValue(String UseForValue) {
    userForValue = UseForValue;
    notifyListeners();
  }
  //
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

  bool isRegister = false;
  void updateIsRegister(bool register) {
    isRegister = register;
    notifyListeners();
  }

  bool isPasswordObscured = true;
  void togglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    notifyListeners();
  }

  bool isConfirmPasswordObscured = true;
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordObscured = !isConfirmPasswordObscured;
    notifyListeners();
  }

  void agreeTermsCPP() {
    tcPP = !tcPP;
    log("tcPP:$tcPP");
    notifyListeners();
  }

  Timer? _timer;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  int _sendOTPCount = 60;
  bool isTimerVisible = true;
  String getSendOTPCount() {
    return '${_sendOTPCount.toString().padLeft(2, '0')}s';
  }

  int get sendOTPCount => _sendOTPCount;
  void initTimer() {
    isTimerVisible = true; // Make the timer visible when starting the timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_sendOTPCount > 0) {
        _sendOTPCount--;
        notifyListeners(); // Notify listeners after a second has passed
      } else {
        stopTimer();
        isTimerVisible = false; // Hide the timer once it reaches 0
        notifyListeners();
      }
    });
    notifyListeners(); // Notify listeners when the timer starts
  }

  void stopTimer() {
    _timer?.cancel();
    notifyListeners();
  }

  void resetTimer() {
    // Reset the OTP countdown and reinitialize the timer
    _sendOTPCount = 60;
    isTimerVisible = true; // Make the timer visible again when reset
    initTimer();
    notifyListeners();
  }

  // Future<void> sendOtp(String email, String useFor) async {
  //   final url = BhamasaApiConstant.sendOtpApi;
  //   final AuthRepository authRepo = AuthRepository();
  //
  //   log('Send otp Called');
  //   try {
  //     final response = await authRepo.sendOtp(email, useFor);
  //
  //     if (response.status) {
  //
  //       await Navigator.pushNamed(navKey.currentContext!, '/otpVerification');
  //
  //
  //
  //
  //     } else {
  //       // Show error dialog
  //       CustomSnackbar.redShowSnackBar("Error", response.message);
  //
  //       // _showErrorDialog(context, "Else Login Failed", response.message);
  //     }
  //
  //   } on SocketException {
  //     Utils.toastMessage("No Internet connection");
  //     throw FetchDataException('No Internet connection');
  //   } catch (e) {
  //     print("Error in sendOtp >>>>>>>> ${e.toString()}");
  //     return;
  //   }finally {
  //
  //   }
  // }
  Future<void> resendOTP() async {
    if (_sendOTPCount <= 0) {
      resetTimer();
      sendOtp();

    }
  }
  Future<Future<Object?>> sendOtp() async {
    final AuthRepository authRepo = AuthRepository();
    // final url = BhamasaApiConstant.sendOtpApi;
// final email = emailController.text;
final useFor = userForValue;
    final email = emailController.text;

    // final email = "devesh.prajapat@inventcolab.com";
// final useFor = 'SignUp';
    log("use for value in send otp $userForValue $email");



    final response = await authRepo.sendOtp(email, useFor);
    log("response code is ${response.status.toString()}");
    if (response.status) {
      log("sentotp code ${response.message}");
      return Navigator.pushNamed(
        navKey.currentContext!,
        AppRoutes.otpVerification,
      );
      // return OtpResponse.fromJson(jsonDecode(response.message));
    } else {
      CustomSnackbar.redShowSnackBar("Error", response.message);
      // return null ;
      throw Exception("Failed to login");
    }
  }
  Future<void> verifyOtp() async {
    final url = BhamasaApiConstant.verifyOtpApi;
    final otp = int.parse(otpController.text);
    final email = emailController.text;
    final useFor = userForValue;

    log("use for value in verify otp $userForValue");

    final AuthRepository authRepo = AuthRepository();

    log("this is controller stored otp ==> $otp");

    final response = await authRepo.verifyOtp(email, useFor, otp);
    log("response code is ${response.status.toString()}");

    if (response.status) {
      log("verify otp code ${response.message}");

      if (userForValue == "ForgetPassword") {
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.setPassword,
              (route) => false,
        );
      } else if (userForValue == "SignUp") {
        // ✅ Call signup function here
        // final authProvider = Provider.of<AuthenticationProvider>(navKey.currentContext!, listen: false);
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.setPassword,
              (route) => false,
        );
      }
      else {
        // Default case, e.g., login
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.dashboard,
              (route) => false,
        );
      }
    } else {
      throw Exception("Failed to verify OTP");
    }
  }
  //Login Provider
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
  //Set Password
  Future<void> setPassword() async {
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    setLoading(true);
    notifyListeners();

    final email = emailController.text;
    final password = passwordController.text;

    try {
      log("$email $password");
      final response = await authRepo.setPassword(email,password);

      if (response.status) {
        if (isRegister) {
          Navigator.pushNamed(
            navKey.currentContext!,
            AppRoutes.accountSuccessfully,
          );
        } else
        {
          showDialog(
            context: navKey.currentContext!,
            barrierDismissible: false,
            builder: (context) => BahamasModal(
              title: 'Successfully Changed',
              message:
              'Your password has been successfully changed!',
              buttonText: 'Back to Login',
              onButtonPressed: () {
                Navigator.pop(context);
              },
            ),
          );
        }
        // await Navigator.pushNamedAndRemoveUntil(
        //   navKey.currentContext!,
        //   AppRoutes.dashboard,
        //       (route) => false,
        // );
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




//login
  Future<void> login() async {
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    setLoading(true);
    notifyListeners();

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
          CustomSnackbar.redShowSnackBar("Account Approval", "Your Account is Approved");

        // await Navigator.pushNamedAndRemoveUntil(
        //   navKey.currentContext!,
        //   AppRoutes.dashboard,
        //       (route) => false,
        // );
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
//SignUp

  Future<void> signUp() async {
    final constituencyid = sp?.getString(LocalConfig.selectConstituency);
    final prefs = await SharedPreferences.getInstance();
    final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
    final AuthRepository authRepo = AuthRepository();
    setLoading(true);
    notifyListeners();
    final name = nameController.text;
    final email = emailController.text;
    final image = uploadImageController.text;
    final password = passwordController.text;

    try {
      log("$email $password");
      final response = await authRepo.signUp(name , email,constituencyid,image, password,);

      if (response.status) {
        log("sign up else status ${response.status}");
        log("${response.token} in login provider");
        sp?.putString(LocalConfig.token, response.token ?? "");
        sp?.putString(LocalConfig.rememberEmail, email);
        sp?.putString(LocalConfig.rememberPassword, password);
        setLoading(false);
        notifyListeners();
        await Navigator.pushNamed(
          navKey.currentContext!,
          AppRoutes.accountSuccessfully,

        );
        return;
      } else {
        // Show error dialog
        log("sign up else status ${response.status}");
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

  }

