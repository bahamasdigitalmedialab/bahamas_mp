import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';

class Utils {
  static void fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode nextFocus) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static unAuthtoastMessage() {
    Fluttertoast.showToast(
      msg: 'You Are Not Authorised',
      backgroundColor: Colors.red,
      textColor: Colors.white,
      // toastLength: Toast.LENGTH_LONG,
    );
  }

  // Future<List<Placemark>> placemarkFromCoordinates(double lat, double lng) async {
  //   try {
  //     final coordinates = Coordinates(lat, lng);
  //     List<Placemark> placemarks = await placemarkFromCoordinates(coordinates.latitude, coordinates.longitude);
  //     return placemarks;
  //   } catch (e) {
  //     print("Error fetching placemark: $e");
  //     return [];
  //   }
  // }
  static Future<PermissionStatus> requestStoragePermission() async {
    final status = await Permission.manageExternalStorage.status;
    if (!status.isGranted) {
      return await Permission.manageExternalStorage.request();
    }
    return status;
  }

  static toastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      // toastLength: Toast.LENGTH_LONG,
    );
  }

  static greentoastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      // toastLength: Toast.LENGTH_LONG,
    );
  }

  static void flushbarErrorMessage(String message, BuildContext context) {
    showFlushbar(
        context: context,
        flushbar: Flushbar(
          message: message,
          flushbarPosition: FlushbarPosition.TOP,
          forwardAnimationCurve: Curves.decelerate,
          borderRadius: BorderRadius.circular(8),
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          padding: EdgeInsets.all(15),
          reverseAnimationCurve: Curves.easeOut,
          positionOffset: 20,
          icon: Icon(
            Icons.error,
            size: 30,
            color: Colors.white,
          ),
          // title: 'safe',
          // messageColor: Colors.red,
          backgroundColor: Colors.red,
          duration: Duration(seconds: 4),
        )..show(context));
  }

  static void flushbarSuccessMessage(String message, BuildContext context) {
    showFlushbar(
        context: context,
        flushbar: Flushbar(
          message: message,
          flushbarPosition: FlushbarPosition.TOP,
          forwardAnimationCurve: Curves.decelerate,
          borderRadius: BorderRadius.circular(8),
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          padding: EdgeInsets.all(15),
          reverseAnimationCurve: Curves.easeOut,
          positionOffset: 20,
          icon: Icon(
            Icons.check_circle,
            size: 30,
            color: Colors.white,
          ),
          // title: 'safe',
          // messageColor: Colors.red,
          backgroundColor: Colors.green,
          duration: Duration(seconds: 4),
        )..show(context));
  }

  static snackBar(String message, BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(message)));
  }

  static actionSnackBar(
      String message, SnackBarAction? action, BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.green, action: action, content: Text(message)));
  }
}
