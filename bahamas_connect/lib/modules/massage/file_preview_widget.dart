import 'dart:io';

import 'package:flutter/material.dart';

class FilePreviewWidget extends StatelessWidget {
  final File? file;

  const FilePreviewWidget({Key? key, required this.file}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (file == null) return Text("No file selected");

    return Image.file(
      file!,
      fit: BoxFit.contain,
    );
  }
}