class PollQuestionListModel {
  final int status;
  final String statusText;
  final String message;
  final PollQuestionListData data;
  final int exeTime;

  PollQuestionListModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory PollQuestionListModel.fromJson(Map<String, dynamic> json) {
    return PollQuestionListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: PollQuestionListData.fromJson(json['data']),
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusText': statusText,
      'message': message,
      'data': data.toJson(),
      'exeTime': exeTime,
    };
  }
}
class PollQuestionListData {
  final List<PollQuestionModel> data;

  PollQuestionListData({required this.data});

  factory PollQuestionListData.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<PollQuestionModel> questions =
    list.map((item) => PollQuestionModel.fromJson(item)).toList();

    return PollQuestionListData(data: questions);
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((q) => q.toJson()).toList(),
    };
  }
}
class PollQuestionModel {
  final String pollId;
  final String text;
  final String type; // "SingleChoice" / "MultipleChoice"
  final List<String> options;
  final String launchDate;
  final String closeDate;
  final bool anonymous;
  final bool isActive;
  final bool isDelete;
  final String id;
  final String createdAt;
  final String updatedAt;
  final int v;

  PollQuestionModel({
    required this.pollId,
    required this.text,
    required this.type,
    required this.options,
    required this.launchDate,
    required this.closeDate,
    required this.anonymous,
    required this.isActive,
    required this.isDelete,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory PollQuestionModel.fromJson(Map<String, dynamic> json) {
    var optionList = json['options'] as List;
    List<String> options = optionList.map((i) => i.toString()).toList();

    return PollQuestionModel(
      pollId: json['poll_id'] ?? "",
      text: json['text'] ?? "",
      type: json['type'] ?? "",
      options: options,
      launchDate: json['launch_date'] ?? "",
      closeDate: json['close_date'] ?? "",
      anonymous: json['anonymous'] ?? false,
      isActive: json['is_active'] ?? false,
      isDelete: json['is_delete'] ?? false,
      id: json['_id'] ?? "",
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'poll_id': pollId,
      'text': text,
      'type': type,
      'options': options,
      'launch_date': launchDate,
      'close_date': closeDate,
      'anonymous': anonymous,
      'is_active': isActive,
      'is_delete': isDelete,
      '_id': id,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
    };
  }
}