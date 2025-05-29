class FeedbackQuestionModel {
  final String question;
  final String type; // single_choice, multi_choice, text
  final List<String> options;

  FeedbackQuestionModel({
    required this.question,
    required this.type,
    this.options = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      "question": question,
      "type": type,
      "option": type != "text" ? options : [],
    };
  }

  bool isValid() {
    if (type != "text" && options.length < 2) {
      return false; // Minimum 2 options required for choice types
    }
    return true;
  }
}
class EventResponse {
  final dynamic status;
  final String statusText;
  final dynamic id;
  final int exeTime;

  EventResponse({
    required this.status,
    required this.statusText,
    this.id,
    required this.exeTime,
  });

  factory EventResponse.fromJson(Map<String, dynamic> json) {
    return EventResponse(
      status: json['status'] ?? 404,
      statusText: json['statusText'] ?? "",
      id: json['data']["_id"] ?? "",
      exeTime: json['exeTime'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': statusText,
      'data': {
        "_id": id,
      },
      'exeTime': exeTime,
    };
  }
}