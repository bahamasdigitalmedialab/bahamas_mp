import 'package:flutter/material.dart';

void showBahamasBottomSheet(BuildContext context, Widget child) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
    ),
    backgroundColor: Colors.white,
    builder: (BuildContext context) {
      return child;
    },
  );
}
