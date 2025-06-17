import 'dart:developer';

import 'package:flutter/material.dart';

import '../core/utils/app_colors.dart';
import '../main.dart';

class CustomSnackbar {
  CustomSnackbar._();

  // For error or alert ...........................
  static void redShowSnackBar(String title, String message, {bool redMessage = true}) {
    log("message   ==> $message");

    if (navKey.currentContext != null && mountedContext(navKey.currentContext!)) {
      ScaffoldMessenger.of(navKey.currentContext!).clearSnackBars();

      if (redMessage) {
        ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
          SnackBar(
            content: Text(
              title.isEmpty ? message : '$title\n$message',
              style: TextStyle(color: AppColors.white),
            ),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(MediaQuery.of(navKey.currentContext!).size.width * 0.03),
          ),
        );
      }
    } else {
      log("Unable to show snackbar: Context is not available.");
    }
  }

  // For successful result ...................
  static void greenShowSnackBar(String title, String message) {
    log("message   ==> $message");

    if (navKey.currentContext != null && mountedContext(navKey.currentContext!)) {
      ScaffoldMessenger.of(navKey.currentContext!).clearSnackBars();
      ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
        SnackBar(

          content: Text(
            title.isEmpty ? message : '$title\n$message',
            style: const TextStyle(color: AppColors.white,),
          ),
          backgroundColor: AppColors.green,
          behavior: SnackBarBehavior.floating,
          dismissDirection: DismissDirection.horizontal,
          margin: EdgeInsets.all(MediaQuery.of(navKey.currentContext!).size.width * 0.04),
        ),
      );
    } else {
      log("Unable to show snackbar: Context is not available.");
    }
  }

  // For successful result ...................
  static void showSnackBar(String title, String message, bool isSuccess) {
    log("message   ==> $message");

    if (navKey.currentContext != null && mountedContext(navKey.currentContext!)) {
      ScaffoldMessenger.of(navKey.currentContext!).clearSnackBars();
      ScaffoldMessenger.of(navKey.currentContext!).showSnackBar(
        SnackBar(
          content: Text(title.isEmpty ? message : '$title\n$message',
              style: const TextStyle(color: AppColors.white)),
          backgroundColor: isSuccess ? AppColors.green : Colors.redAccent,
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          dismissDirection: DismissDirection.horizontal,
          margin: EdgeInsets.all(MediaQuery.of(navKey.currentContext!).size.width * 0.03),
        ),
      );
    } else {
      log("Unable to show snackbar: Context is not available.");
    }
  }

  // Helper method to check if the context is still mounted
  static bool mountedContext(BuildContext context) {
    return context.findRenderObject()?.attached ?? false;
  }
}