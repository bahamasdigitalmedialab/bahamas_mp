// import 'dart:io';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:media_kit/media_kit.dart';
//
// class FileUploadService {
//   Future<String?> uploadFile({
//     required String filePath,
//     required String type, // "image", "video", or "audio"
//   }) async {
//     final url = Uri.parse("https://your-api-endpoint.com/upload");
//
//     final file = File(filePath);
//     final request = http.MultipartRequest('POST', url);
//
//     final mimeType = type == 'image'
//         ? 'image/jpeg'
//         : type == 'video'
//         ? 'video/mp4'
//         : 'audio/aac';
//
//     final fileName = filePath.split('/').last;
//
//     request.files.add(await http.MultipartFile.fromPath(
//       'file',
//       filePath,
//
//       contentType: MediaType.parse(mimeType),
//     ));
//
//     try {
//       final response = await request.send();
//       final responseBody = await response.stream.bytesToString();
//       final jsonResponse = json.decode(responseBody);
//       return jsonResponse['url']; // Return download URL from your backend
//     } catch (e) {
//       print("❌ File upload error: $e");
//       return null;
//     }
//   }
// }