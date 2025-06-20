import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../file_upload/provider/file_upload_provider.dart';
import '../file_preview_widget.dart';

class FilePreviewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FileUploadProvider>(context);
    final file = provider.selectedFile;

    return Scaffold(
      appBar: AppBar(title: Text("Preview")),
      body: Center(
        child: Column(
          children: [
            Expanded(child: FilePreviewWidget(file: file)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back),
                    label: Text("Back"),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => provider.uploadSelectedFile("image"), // change type as needed
                    icon: Icon(Icons.cloud_upload),
                    label: Text("Upload"),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}