

class PollsResponse {
  final int status;
  final String statusText;
  final String message;
  final int exeTime;

  PollsResponse({
    required this.status,
    required this.statusText,
    required this.message,
    required this.exeTime,
  });

  factory PollsResponse.fromJson(Map<String, dynamic> json) {
    return PollsResponse(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusText': statusText,
      'message': message,
      'exeTime': exeTime,
    };
  }
}

class PollsAndSurveysModel {
  final int status;
  final String statusText;
  final String message;
  final PollsAndSurveysData? data;
  final int exeTime;

  PollsAndSurveysModel({
    required this.status,
    required this.statusText,
    required this.message,
    this.data,
    required this.exeTime,
  });

  factory PollsAndSurveysModel.fromJson(Map<String, dynamic> json) {
    return PollsAndSurveysModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: PollsAndSurveysData.fromJson(json['data']),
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
class PollsAndSurveysData {
  final List<PollOrSurvey> docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  PollsAndSurveysData({
    required this.docs,
    required this.totalDocs,
    required this.limit,
    required this.page,
    required this.totalPages,
    required this.pagingCounter,
    required this.hasPrevPage,
    required this.hasNextPage,
    this.prevPage,
    this.nextPage,
  });

  factory PollsAndSurveysData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<PollOrSurvey> polls = docList.map((item) => PollOrSurvey.fromJson(item)).toList();

    return PollsAndSurveysData(
      docs: polls,
      totalDocs: json['totalDocs'],
      limit: json['limit'],
      page: json['page'],
      totalPages: json['totalPages'],
      pagingCounter: json['pagingCounter'],
      hasPrevPage: json['hasPrevPage'],
      hasNextPage: json['hasNextPage'],
      prevPage: json['prevPage'],
      nextPage: json['nextPage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'docs': docs.map((v) => v.toJson()).toList(),
      'totalDocs': totalDocs,
      'limit': limit,
      'page': page,
      'totalPages': totalPages,
      'pagingCounter': pagingCounter,
      'hasPrevPage': hasPrevPage,
      'hasNextPage': hasNextPage,
      'prevPage': prevPage,
      'nextPage': nextPage,
    };
  }
}
class PollOrSurvey {
  final String id;
  final String title;
  final String constituencyId;
  // final CreatedBy createdBy;
  final dynamic createdBy;
  final String description;
  final String type; // "Polls" or "Surveys"
  final String status; // "Draft", "Active", "Completed"
  final dynamic showResults; // "Draft", "Active", "Completed"
  final String startDate;
  final String endDate;
  final List<dynamic> targetAudience;
  final bool anonymous;
  final bool isActive;
  final bool isDelete;
  final dynamic isVoted;
  final String createdAt;
  final String updatedAt;
  final int v;
  final int totalResponse;
  final int filtered_questions;
  final List<Question> questions; // New field

  PollOrSurvey({
    required this.id,
    required this.title,
    required this.constituencyId,
    required this.createdBy,
    required this.description,
    required this.type,
    required this.status,
    required this.showResults,
    required this.startDate,
    required this.endDate,
    required this.targetAudience,
    required this.anonymous,
    required this.isActive,
    required this.isDelete,
    required this.isVoted,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.totalResponse,
    required this.filtered_questions,
    required this.questions

  });
  String get timeLeft {
    if (endDate.isEmpty || endDate == "") return "N/A";

    try {
      DateTime end = DateTime.parse(endDate).toLocal();
      DateTime now = DateTime.now();

      if (end.isBefore(now)) {
        return "Poll Ended";
      }

      Duration difference = end.difference(now);

      if (difference.inDays > 0) {
        return "${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} left";
      } else if (difference.inHours > 0) {
        return "${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} left";
      } else if (difference.inMinutes > 0) {
        return "${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} left";
      } else {
        return "Ending soon";
      }
    } catch (e) {
      return "Invalid Date";
    }
  }
  dynamic get progressUntilEnd {
    if (startDate.isEmpty || endDate.isEmpty) return 0.0;

    try {
      final DateTime start = DateTime.parse(startDate).toLocal();
      final DateTime end = DateTime.parse(endDate).toLocal();
      final DateTime now = DateTime.now();

      if (now.isAfter(end)) return 1.0;
      if (now.isBefore(start)) return 0.0;

      final totalDuration = end.difference(start).inSeconds;
      final elapsedDuration = now.difference(start).inSeconds;
      if (totalDuration <= 0) return 0.0;
      double progress = elapsedDuration / totalDuration;
      return progress.clamp(0.0, 1.0);
    } catch (e) {
      return 0.0;
    }
  }
  factory PollOrSurvey.fromJson(Map<String, dynamic> json) {
    final createdByJson = json['created_by'];
    var questionsJson = json['filtered_questions'] as List?;
    List<Question> questions = questionsJson
        ?.map((item) => Question.fromJson(item as Map<String, dynamic>))
        .toList() ??
        [];

    return PollOrSurvey(
      id: json['_id'],
      title: json['title'],
      constituencyId: json['constituency_id'],
      createdBy: json['created_by'],
      // createdBy: CreatedBy.fromJson(createdByJson),
      description: json['description'],
      type: json['type'],
      status: json['status'],
      showResults: json['show_results'],
      startDate: json['start_date'] ?? "",
      endDate: json['end_date'] ?? "",
      targetAudience: json['target_audience'] ?? [],
      anonymous: json['anonymous'] ?? false,
      isActive: json['is_active'],
      isDelete: json['is_delete'] ?? false,
      isVoted: json['is_voted'] ?? false,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
      totalResponse: json['total_response'] ?? 0,
      filtered_questions:  (json['filtered_questions'] as List).length,
      questions: questions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'constituency_id': constituencyId,
      // 'created_by': createdBy.toJson(),
      'created_by': createdBy,
      'description': description,
      'type': type,
      'status': status,
      'show_results': showResults,
      'start_date': startDate,
      'end_date': endDate,
      'target_audience': targetAudience,
      'anonymous': anonymous,
      'is_active': isActive,
      'is_delete': isDelete,
      'is_voted': isVoted,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
      'total_response': totalResponse,
      'filtered_questions': filtered_questions,
    };
  }
}
class Question {
  final String id;
  final String text;
  final String type; // e.g., "SingleChoice", "Text", etc.
  final List<String> options;

  Question({
    required this.id,
    required this.text,
    required this.type,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    var optionsList = json['options'] as List?;
    List<String> options = optionsList?.map((item) => item.toString()).toList() ?? [];

    return Question(
      id: json['_id'],
      text: json['text'],
      type: json['type'],
      options: options,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'text': text,
      'type': type,
      'options': options,
    };
  }
}
class CreatedBy {
  final String id;
  final String name;
  final String email;

  CreatedBy({
    required this.id,
    required this.name,
    required this.email,
  });

  factory CreatedBy.fromJson(Map<String, dynamic> json) {
    return CreatedBy(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
    };
  }
}