class FileUploadResponse {
  final String url;
  final String type;

  FileUploadResponse({required this.url, required this.type});

  factory FileUploadResponse.fromJson(Map<String, dynamic> json) {
    return FileUploadResponse(
      url: json['url'],
      type: json['type'],
    );
  }
}