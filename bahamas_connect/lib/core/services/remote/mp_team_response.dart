class DeleteTeamMemberResponse {
  final int status;
  final String statusText;
  final int exeTime;

  DeleteTeamMemberResponse({
    required this.status,
    required this.statusText,
    required this.exeTime,
  });

  factory DeleteTeamMemberResponse.fromJson(Map<String, dynamic> json) {
    return DeleteTeamMemberResponse(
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