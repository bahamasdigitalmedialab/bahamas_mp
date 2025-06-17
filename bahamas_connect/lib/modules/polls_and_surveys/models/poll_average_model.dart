class PollResultModel {
  final int status;
  final String statusText;
  final String message;
  final Map<dynamic, PollQuestionResult> data;
  final int exeTime;

  PollResultModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory PollResultModel.fromJson(Map<String, dynamic> json) {
    final dataMap = json['data'] as Map<String, dynamic>;
    final Map<String, PollQuestionResult> questions = {};

    dataMap.forEach((key, value) {
      questions[key] = PollQuestionResult.fromJson(value);
    });

    return PollResultModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: questions,
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    data.forEach((key, value) {
      result[key] = value.toJson();
    });

    return {
      'status': status,
      'statusText': statusText,
      'message': message,
      'data': result,
      'exeTime': exeTime,
    };
  }
}
class PollQuestionResult {
  final String questionText;
  final String type; // SingleChoice / MultipleChoice / FreeText
  final Map<dynamic, double> options;
  final int totalResponses;

  PollQuestionResult({
    required this.questionText,
    required this.type,
    required this.options,
    required this.totalResponses,
  });

  factory PollQuestionResult.fromJson(Map<String, dynamic> json) {
    final optionsJson = json['options'] as Map<String, dynamic>;
    final Map<String, double> optionMap = {};

    optionsJson.forEach((key, value) {
      optionMap[key] = value.toDouble();
    });

    return PollQuestionResult(
      questionText: json['question_text'] ?? "",
      type: json['type'] ?? "",
      options: optionMap,
      totalResponses: json['total_responses'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question_text': questionText,
      'type': type,
      'options': options.map((k, v) => MapEntry(k, v)),
      'total_responses': totalResponses,
    };
  }
}