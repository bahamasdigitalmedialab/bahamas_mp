// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:path_provider/path_provider.dart';
// import 'dart:io';
// import '../../../core/utils/utils.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
//
// class PdfViewerScreen extends StatefulWidget {
//   final String pdfUrl;
//
//   const PdfViewerScreen({Key? key, required this.pdfUrl}) : super(key: key);
//
//   @override
//   State<PdfViewerScreen> createState() => _PdfViewerScreenState();
// }
//
// class _PdfViewerScreenState extends State<PdfViewerScreen> {
//   late String filePath;
//   Future<File> downloadAndSavePdf(String url) async {
//     final response = await http.get(Uri.parse(url));
//     final documentDirectory = await getApplicationDocumentsDirectory();
//     final localPath = '${documentDirectory.path}/youth-plan.pdf';
//
//     final file = File(localPath);
//     await file.writeAsBytes(response.bodyBytes);
//     action: SnackBarAction(
//       label: "Open",
//       onPressed: () {
//         OpenFile.open(filePath); // Opens file using open_file package
//       },
//     ),
//     return file;
//   }
//
//   Future<void> loadPdf() async {
//     setState(() {});
//     try {
//       final file = await downloadAndSavePdf(widget.pdfUrl);
//       filePath = file.path;
//       setState(() {});
//     } catch (e) {
//       print("Error loading PDF: $e");
//       Utils.toastMessage("Failed to load PDF");
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       loadPdf();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("View PDF")),
//       body: filePath.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : PDFView(filePath: filePath),
//     );
//   }
// }