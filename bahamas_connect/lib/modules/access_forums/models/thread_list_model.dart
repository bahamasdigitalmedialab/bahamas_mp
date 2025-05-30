// thread_list_model.dart
import 'package:flutter/foundation.dart';

class ThreadListModel {
  final int status;
  final String statusText;
  final String message;
  final ThreadListData data;
  final int exeTime;

  ThreadListModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory ThreadListModel.fromJson(Map<String, dynamic> json) {
    return ThreadListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: ThreadListData.fromJson(json['data']),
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

class ThreadListData {
  final List<Thread>? docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  ThreadListData({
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

  factory ThreadListData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<Thread> threads = docList.map((item) => Thread.fromJson(item)).toList();

    return ThreadListData(
      docs: json['json']!= null ? threads : null,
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
      'docs': docs?.map((v) => v.toJson()).toList(),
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
class ThreadModel {
  final int status;
  final String statusText;
  final String message;
  final Thread data;
  final int exeTime;

  ThreadModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory ThreadModel.fromJson(Map<String, dynamic> json) {
    return ThreadModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: Thread.fromJson(json['data']),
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


class Thread {
  final String id;
  final String title;
  final String forumId;
  final ThreadCreatedBy createdBy;
  final String content;
  final int commentCount;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;

  Thread({
    required this.id,
    required this.title,
    required this.forumId,
    required this.createdBy,
    required this.content,
    required this.commentCount,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });


  String get timeAgo {
    DateTime created = DateTime.parse(createdAt);
    DateTime updated = DateTime.parse(updatedAt);

    Duration diff = updated.difference(created);

    if (diff.inSeconds < 60) {
      return "${diff.inSeconds} sec${diff.inSeconds == 1 ? '' : 's'} ago";
    } else if (diff.inMinutes < 60) {
      return "${diff.inMinutes} min${diff.inMinutes == 1 ? '' : 's'} ago";
    } else if (diff.inHours < 24) {
      int hours = diff.inHours;
      int minutes = diff.inMinutes % 60;
      return "$hours hr${hours == 1 ? '' : 's'} $minutes min${minutes == 1 ? '' : 's'} ago";
    } else {
      int days = diff.inDays;
      int hours = diff.inHours % 24;
      return "$days day${days == 1 ? '' : 's'} $hours hr${hours == 1 ? '' : 's'} ago";
    }
  }

  factory Thread.fromJson(Map<String, dynamic> json) {
    return Thread(
      id: json['_id'],
      title: json['title'],
      forumId: json['forum_id'],
      createdBy: json['created_by'] != null
          ? ThreadCreatedBy.fromJson(json['created_by'])
          : ThreadCreatedBy.empty(),
      content: json['content'],
      commentCount: json['comment_count'],
      isActive: json['is_active'],
      isDelete: json['is_delete'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'forum_id': forumId,
      'created_by': createdBy.toJson(),
      'content': content,
      'comment_count': commentCount,
      'is_active': isActive,
      'is_delete': isDelete,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
    };
  }
}

class ThreadCreatedBy {
  final String id;
  final String name;
  final String? email;
  final String image;

  ThreadCreatedBy({
    required this.id,
    required this.name,
    required this.email,
    this.image = "",
  });

  factory ThreadCreatedBy.fromJson(Map<String, dynamic> json) {
    return ThreadCreatedBy(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      image: json['image'],
    );
  }

  static ThreadCreatedBy empty() {
    return ThreadCreatedBy(
      id: "",
      name: "",
      email: "",
      image: "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'image': image,
    };
  }
}