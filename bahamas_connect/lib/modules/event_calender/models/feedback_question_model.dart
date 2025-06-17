import 'event_model.dart';

class FeedbackListModel {
  final int status;
  final String statusText;
  final String message;
  final FeedbackModel? data;
  final int exeTime;

  FeedbackListModel({
    required this.status,
    required this.statusText,
    required this.message,
    this.data,
    required this.exeTime,
  });

  factory FeedbackListModel.fromJson(Map<String, dynamic> json) {
    return FeedbackListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: json['data']!= null ?FeedbackModel.fromJson(json['data']) : null,
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusText': statusText,
      'message': message,
      'data': data?.toJson(),
      'exeTime': exeTime,
    };
  }
}
class FeedbackModel {
  // final EventDetailData event;

  final List<FeedbackQuestion> data;

  // final List<dynamic> userAnswers;

  FeedbackModel({
    // required this.event,

    required this.data,

    // required this.userAnswers,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    var qnaList = json['data'] as List;
    List<FeedbackQuestion> questions = qnaList.map((item) => FeedbackQuestion.fromJson(item)).toList();

    return FeedbackModel(
      // event: json['event_id'] != null ? EventDetailData.fromJson(json['event_id']) : EventDetailData.empty(),

      data: questions,

      // userAnswers: json['user_answers'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'event_id': event.toJson(),

      'qna': data.map((q) => q.toJson()).toList(),

      // 'user_answers': userAnswers,
    };
  }
}
class FeedbackListData {
  // final EventDetailData event;
  final String createdBy;
  final bool isActive;
  final bool isDelete;
  final String id;
  final List<FeedbackQuestion> qna;
  final String createdAt;
  final String updatedAt;
  final int v;
  // final List<dynamic> userAnswers;

  FeedbackListData({
    // required this.event,
    required this.createdBy,
    required this.isActive,
    required this.isDelete,
    required this.id,
    required this.qna,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    // required this.userAnswers,
  });

  factory FeedbackListData.fromJson(Map<String, dynamic> json) {
    var qnaList = json['qna'] as List;
    List<FeedbackQuestion> questions = qnaList.map((item) => FeedbackQuestion.fromJson(item)).toList();

    return FeedbackListData(
      // event: json['event_id'] != null ? EventDetailData.fromJson(json['event_id']) : EventDetailData.empty(),
      createdBy: json['created_by'],
      isActive: json['is_active'],
      isDelete: json['is_delete'],
      id: json['_id'],
      qna: questions,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
      // userAnswers: json['user_answers'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'event_id': event.toJson(),
      'created_by': createdBy,
      'is_active': isActive,
      '_id': id,
      'qna': qna.map((q) => q.toJson()).toList(),
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
      // 'user_answers': userAnswers,
    };
  }
}
class FeedbackQuestion {
  final String question;
  final String type; // single_choice, multi_choice, text, yes_no
  final List<String> options;
  final String id;

  FeedbackQuestion({
    required this.question,
    required this.type,
    required this.options,
    required this.id,
  });

  factory FeedbackQuestion.fromJson(Map<String, dynamic> json) {
    var optionList = json['option'] as List?;
    List<String> options = optionList?.map((i) => i.toString()).toList() ?? [];

    return FeedbackQuestion(
      question: json['question'] ?? "",
      type: json['type'] ?? "text",
      options: options,
      id: json['_id'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'type': type,
      'option': options.isNotEmpty ? options : null,
      '_id': id,
    };
  }
}