
import 'package:bahamas_connect/modules/access_forums/models/comment_model.dart';

class ThreadWithCommentModel {
  final int status;
  final String statusText;
  final String message;
  final ThreadWithCommentData data;
  final int exeTime;

  ThreadWithCommentModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory ThreadWithCommentModel.fromJson(Map<String, dynamic> json) {
    return ThreadWithCommentModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: ThreadWithCommentData.fromJson(json['data']),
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

class ThreadWithCommentData {
  final List<CommentModel> docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  ThreadWithCommentData({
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

  factory ThreadWithCommentData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;

    List<CommentModel> comments = [];

    if (docList.isNotEmpty) {
      comments = docList.map((item) => CommentModel.fromJson(item)).toList();
    }


    return ThreadWithCommentData(
      docs: comments,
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
      'docs': docs.map((v) => v).toList(),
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