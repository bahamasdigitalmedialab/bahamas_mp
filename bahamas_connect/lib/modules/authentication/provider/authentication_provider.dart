import 'dart:async';
import 'dart:developer';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../components/Bahamas_modal.dart';
import '../../../components/customSnackBar.dart';
import '../../../core/routes/routes.dart';
import '../../../core/services/local/local_config.dart';
import '../../../core/services/repository/auth_repository.dart';
import '../../../core/utils/api_constants.dart';
import '../../../core/utils/utils.dart';
import '../../../main.dart';
import '../biometric/biometric_config.dart';
import 'dart:io';

class AuthenticationProvider extends ChangeNotifier {
  bool tcPP = false;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController uploadImageController = TextEditingController();
  TextEditingController constituencyController = TextEditingController();
  // Map<String, String> headers = {
  //   "Content-Type": "application/json",
  //   "Authorization": 'Bearer ' ?? "",
  //   "Connection": "Keep-Alive",
  //   "Keep-Alive": "timeout=5, max=1000",
  // };
  // final authRepo = AuthRepository();
  String _uploadedImageUrl= "";
  String get uploadedImageUrl => _uploadedImageUrl;
  void setimageurl (String url){
    _uploadedImageUrl = url;
    notifyListeners();
  }

  File? _imageFile;
  File? get imageFile => _imageFile;
  setImageFile(File file) {
    _imageFile = file;
  }

  Future<void> pickImage(ImageSource source) async {
    final AuthRepository authRepo = AuthRepository();

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      print("📷 Selected file: $file");
      print("📂 File path: ${file.path}");
      setImageFile(file);
      // setState(() {
      //   _imageFile = file;
      // });

      // Call the repository to upload the image

      ApiResponse response = await authRepo.updateProfileImage(file);
      response = response;
      // Print full response for debugging
      print("✅ Status: ${response.status}");
      print("📝 Message: ${response.message}");
      notifyListeners();
    } else {
      print('⚠️ No image selected.');
      notifyListeners();
    }
  }
  clearUploadedImage() async {
    _imageFile == null;
    if (_imageFile != null) {
      final file = File(_imageFile!.path);
      if (await file.exists()) {
        await file.delete();
      }
      _imageFile = null;
    }
    // notifyListeners();
    log("this is path ${imageFile?.path}");
  }
  clearController() {
    setLoading(false);
    nameController = TextEditingController();
    emailController = TextEditingController();
    otpController = TextEditingController();
    clearUploadedImage();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    uploadImageController = TextEditingController();
    constituencyController = TextEditingController();
    tcPP = false;
    notifyListeners();
  }

  clearPasswordController() {
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    notifyListeners();
  }
  // String? get uploadedImageUrl => uploadedImageUrl;

 setUploadedImageUrl(String url) async {
    // sp?.setString(LocalConfig.uploadGovernmentID, LocalConfig.uploadGovernmentID,);
    sp?.putString(
      LocalConfig.uploadGovernmentID,
      url,
    );
    // _uploadedImageUrl = url;
    setimageurl(url);
    log("this is setUploadedImageUrl $uploadedImageUrl and controller ==> ${uploadImageController.text}");
    notifyListeners();
  }
  String userForValue = "SignUp";
  void setUseForValue(String UseForValue) {
    userForValue = UseForValue;
    notifyListeners();
  }

  //
  String hideEmail(String email, {int visibleChars = 2}) {
    // Split email into local-part and domain
    // final email = "devesh31@yopmail.com";
    final parts = email.split('@');
    if (parts.length != 2) return email; // Invalid email

    final localPart = parts[0];
    final domain = parts[1];

    // Determine how much to show
    final shownPart = localPart.length > visibleChars
        ? localPart.substring(0, visibleChars)
        : localPart;

    // Replace the rest with stars
    final hiddenPartLength = localPart.length - shownPart.length;
    final hiddenPart = '*' * hiddenPartLength;

    return '$shownPart$hiddenPart@$domain';
  }

  bool isLoading = false;
  bool isLoggedIn = false;

  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }

  bool isButtonLoading = false;

  void setButtonLoading(bool status) {
    isButtonLoading = status;
    notifyListeners();
  }

  void setLoggedIn(bool status) {
    isLoggedIn = status;
    notifyListeners();
  }

  bool isRegister = true;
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

  String getSendOTPCount() {
    return '${_sendOTPCount.toString().padLeft(2, '0')}s';
  }

  int get sendOTPCount => _sendOTPCount;
  bool isTimerVisible = true;
  void initTimer() async {
    stopTimer();
    _sendOTPCount = 60;
    isTimerVisible = true; // Make the timer visible again when reset
    notifyListeners(); // Make the timer visible when starting the timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      print(timer.tick);
      if (_sendOTPCount > 0 || timer.tick < 60) {
        _sendOTPCount = _sendOTPCount - 1;
        log("this is remaining time $_sendOTPCount");
        notifyListeners(); // Notify listeners after a second has passed
      } else {
        stopTimer();
        // _timer?.cancel();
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

  int _sendOTPCount = 60;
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
      reSendOtp();
    }
  }

  Future<void> reSendOtp() async {
    final AuthRepository authRepo = AuthRepository();
    // final url = BhamasaApiConstant.sendOtpApi;
    setLoading(true);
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
      setLoading(false);
      Utils.greentoastMessage("OTP has been Send Again Successfully");
      // return Navigator.popAndPushNamed(
      //   navKey.currentContext!,
      //   AppRoutes.otpVerification,
      // );
      // return OtpResponse.fromJson(jsonDecode(response.message));
    } else {
      CustomSnackbar.redShowSnackBar("Error", response.message);
      // return null ;
      setLoading(false);
      notifyListeners();
      throw Exception("Failed to login");
    }
  }

  Future<Future<Object?>> sendOtp() async {
    final AuthRepository authRepo = AuthRepository();
    // final url = BhamasaApiConstant.sendOtpApi;
    setLoading(true);
// final email = emailController.text;
    final useFor = userForValue;
    final email = emailController.text;

    // final email = "devesh.prajapat@inventcolab.com";
// final useFor = 'SignUp';
    log("use for value in send otp $userForValue $email and uploaded Image ==> ${uploadImageController.text}");

    try {
      final response = await authRepo.sendOtp(email, useFor);
      log("response code is ${response.status.toString()}");
      if (response.status) {
        log("sentotp code ${response.message}");
        setLoading(false);
        Utils.greentoastMessage("OTP has been sent successfully");
        return Navigator.popAndPushNamed(
          navKey.currentContext!,
          AppRoutes.otpVerification,
        );
        // return OtpResponse.fromJson(jsonDecode(response.message));
      } else {
        Utils.toastMessage(response.message);
        // return null ;
        setLoading(false);
        notifyListeners();
        throw "";
        // throw Exception("Failed to login");
      }
    } on Exception catch (e) {
      CustomSnackbar.redShowSnackBar("Error", e.toString());
      // return null ;
      setLoading(false);
      notifyListeners();
      throw "";

      // throw Exception("Failed to login");
    }
  }
  Future<void> verifyOtp() async {
    final url = BhamasaApiConstant.verifyOtpApi;
    final otp = int.parse(otpController.text);
    final email = emailController.text;
    final useFor = userForValue;
    setLoading(true);
    log("use for value in verify otp $userForValue");
    final AuthRepository authRepo = AuthRepository();
    log("this is controller stored otp ==> $otp");
    final response = await authRepo.verifyOtp(email, useFor, otp);
    log("response code is ${response.status.toString()}");
    if (response.status) {
      log("verify otp code ${response.message}");
      setLoading(false);
      if (userForValue == "ForgetPassword") {
        updateIsRegister(false);
        Navigator.popAndPushNamed(
          navKey.currentContext!,
          AppRoutes.setPassword,
        );
      } else if (userForValue == "SignUp") {

        final authProvider = Provider.of<AuthenticationProvider>(
            navKey.currentContext!,
            listen: false);
        // await signUp();
        updateIsRegister(true);

        Navigator.popAndPushNamed(
          navKey.currentContext!,
          AppRoutes.setPassword,
        );
      } else {
        setLoading(false);

        // Default case, e.g., login
        Navigator.pushNamedAndRemoveUntil(
          navKey.currentContext!,
          AppRoutes.dashboard,
          (route) => false,
        );
      }
    } else {
      setLoading(false);
      Utils.toastMessage(response.message ?? "Invalid OTP");
      throw Exception("Failed to verify OTP");
    }
  }

  //Login Provider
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

  // Set/Change Password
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
      final response = await authRepo.setPassword(email, password);

      if (response.status) {
        setLoading(false);
        notifyListeners();
        if (isRegister) {
          Navigator.popAndPushNamed(
            navKey.currentContext!,
            AppRoutes.accountSuccessfully,
          );
        } else {
          showDialog(
            context: navKey.currentContext!,
            barrierDismissible: false,
            builder: (context) => PopScope(
              canPop: false,
              child: BahamasModal(
                isCloseBtn: false,
                topColor: AppColors.green,
                title: 'Successfully Changed',
                message: 'Your password has been successfully changed!',
                buttonText: 'Back to Login',
                onButtonPressed: () {
                  clearController();
                  Navigator.popAndPushNamed(
                      navKey.currentContext!, AppRoutes.signin);
                },
              ),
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
      setLoading(false);
      notifyListeners();
      CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
      // _showErrorDialog(context, "Catch Error", e.toString());
    }
    //finally {
    //   // clearController();
    //   emailController = TextEditingController();
    //   confirmPasswordController = TextEditingController();
    //   passwordController = TextEditingController();
    //   otpController = TextEditingController();
    //   setLoading(false);
    //   notifyListeners();
    // }
  }

//login
//   Future<void> login() async {
//     final prefs = await SharedPreferences.getInstance();
//     final bool? isBiomatric = prefs.getBool(BiometricConfig.isBiometricEnabled);
//     final AuthRepository authRepo = AuthRepository();
//     setLoading(true);
//     notifyListeners();
//
//     final email = emailController.text;
//     final password = passwordController.text;
//
//     try {
//       log("$email $password");
//       final response = await authRepo.login(email, password);
//
//       if (response.status) {
//         log("${response.token} in login provider");
//         sp?.putString(LocalConfig.token, response.token ?? "");
//         sp?.putString(LocalConfig.rememberEmail, email);
//         sp?.putString(LocalConfig.rememberPassword, password);
//         setLoading(false);
//         notifyListeners();
//         log("account approve status is ${response.user?.approveStatus == "pending"}");
//         if (response.user?.approveStatus == "pending") {
//           Utils.snackBar("Your Account Approval status is Pending",
//               navKey.currentContext!);
//
//           // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval status is Pending");
//         } else if (response.user?.approveStatus == "deny") {
//           // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account Approval is Denied");
//           Utils.snackBar(
//               "Your Account Approval is Denied", navKey.currentContext!);
//         } else if (response.user?.approveStatus == "approve") {
//           Utils.snackBar("Your Account is Approved", navKey.currentContext!);
//
//           // CustomSnackbar.redShowSnackBar("Account Approval", "Your Account is Approved");
//
//           // await Navigator.pushNamedAndRemoveUntil(
//           //   navKey.currentContext!,
//           //   AppRoutes.dashboard,
//           //       (route) => false,
//           // );
//         }
//         return;
//       } else {
//         // Show error dialog
//         CustomSnackbar.redShowSnackBar("Error", response.message);
//
//         // _showErrorDialog(context, "Else Login Failed", response.message);
//       }
//     } catch (e) {
//       CustomSnackbar.redShowSnackBar("Catch Error", e.toString());
//       // _showErrorDialog(context, "Catch Error", e.toString());
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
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
    final image = sp?.getString(LocalConfig.uploadGovernmentID);
    // final image = uploadedImageUrl;
    final password = passwordController.text;
    try {
      log("$email $password $uploadedImageUrl");
      final response = await authRepo.signUp(
        name,
        email,
        constituencyid,
        image,
        password,
      );
      if (response.status) {
        log("sign up else status ${response.status}");
        // log("${response.token} in login provider");
        // sp?.putString(LocalConfig.token, response.token ?? "");
        sp?.putString(LocalConfig.token, "SignIn");
        sp?.putString(LocalConfig.rememberEmail, email);
        sp?.putString(LocalConfig.rememberPassword, password);
        // Navigator.popAndPushNamed(navKey.currentContext!, AppRoutes.signin);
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
      clearController();
    }
  }
}
