class ThreadResponse {
  final dynamic status;
  final String statusText;
  final int exeTime;

  ThreadResponse({
    required this.status,
    required this.statusText,

    required this.exeTime,
  });

  factory ThreadResponse.fromJson(Map<String, dynamic> json) {
    return ThreadResponse(
      status: json['status'] ?? 404,
      statusText: json['statusText'] ?? "",

      exeTime: json['exeTime'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': statusText,
      'exeTime': exeTime,
    };
  }
}