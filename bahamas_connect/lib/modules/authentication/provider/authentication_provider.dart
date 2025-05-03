import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool tcPP = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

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
  }

  void resetTimer() {
    // Reset the OTP countdown and reinitialize the timer
    _sendOTPCount = 60;
    isTimerVisible = true; // Make the timer visible again when reset
    initTimer();
    notifyListeners();
  }

  Future<void> resendOTP() async {
    if (_sendOTPCount <= 0) {
      resetTimer();
    }
  }
}
