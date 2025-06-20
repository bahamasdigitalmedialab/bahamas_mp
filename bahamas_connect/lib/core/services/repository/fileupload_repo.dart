import 'package:bahamas_connect/core/utils/api_constants.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:path/path.dart';
import 'package:async/async.dart';
import 'dart:convert';

import '../../../modules/file_upload/file_upload_response.dart';

class FileUploadService {
  // static const String uploadUrl = "http://103.189.173.7:7200/api/common/file-upload";
  static String uploadUrl = BhamasaApiConstant.uploadImage;

  Future<FileUploadResponse> uploadFile(File file, String type) async {
    var request = http.MultipartRequest('POST', Uri.parse(uploadUrl));
    request.fields['type'] = type;

    // Add file
    request.files.add(await _getFile(file));

    final response = await request.send();
    final respStr = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(respStr);
      return FileUploadResponse(
          url: (jsonResponse['result'] as List).first, type: type);
    } else {
      throw Exception("Failed to upload file");
    }
  }

  Future<http.MultipartFile> _getFile(File file) async {
    final stream = http.ByteStream(DelegatingStream.typed(file.openRead()));
    final length = await file.length();
    final multipartFile = http.MultipartFile(
      'file',
      stream,
      length,
      filename: basename(file.path),
    );
    return multipartFile;
  }
}
