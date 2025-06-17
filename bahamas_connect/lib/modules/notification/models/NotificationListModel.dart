class NotificationListModel {
  final int status;
  final String statusText;
  final String message;
  final NotificationListData data;
  final int exeTime;

  NotificationListModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory NotificationListModel.fromJson(Map<String, dynamic> json) {
    return NotificationListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: json['data'] != null ? NotificationListData.fromJson(json['data']) : NotificationListData.empty(),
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
class NotificationListData {
  final List<NotificationGroup> docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  NotificationListData({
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

  factory NotificationListData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<NotificationGroup> groups = docList.map((item) => NotificationGroup.fromJson(item)).toList();

    return NotificationListData(
      docs: groups,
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

  static NotificationListData empty() {
    return NotificationListData(
      docs: [],
      totalDocs: 0,
      limit: 10,
      page: 1,
      totalPages: 0,
      pagingCounter: 0,
      hasPrevPage: false,
      hasNextPage: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'docs': docs.map((g) => g.toJson()).toList(),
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
class NotificationGroup {
  final String id;
  final List<NotificationDataModel> notifications;

  NotificationGroup({required this.id, required this.notifications});

  factory NotificationGroup.fromJson(Map<String, dynamic> json) {
    var notiList = json['notifications'] as List;
    List<NotificationDataModel> notis = notiList.map((item) => NotificationDataModel.fromJson(item)).toList();

    return NotificationGroup(
      id: json['_id'] ?? "",
      notifications: notis,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'notifications': notifications.map((n) => n.toJson()).toList(),
    };
  }
}
class NotificationDataModel {
  final String id;
  final String title;
  final String message;
  final String sendBy;
  final String startDate;
  final bool isRead;
  final String audience;

  NotificationDataModel({
    required this.id,
    required this.title,
    required this.message,
    required this.sendBy,
    required this.startDate,
    required this.isRead,
    required this.audience,
  });

  factory NotificationDataModel.fromJson(Map<String, dynamic> json) {
    return NotificationDataModel(
      id: json['_id'] ?? "",
      title: json['title'] ?? "",
      message: json['message'] ?? "",
      sendBy: json['send_by'] ?? "",
      startDate: json['start_date'] ?? "",
      isRead: json['is_read'] ?? false,
      audience: json['audience'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'message': message,
      'send_by': sendBy,
      'start_date': startDate,
      'is_read': isRead,
      'audience': audience,
    };
  }

  // Helper method to get time grouping
  String get dateGroup {
    DateTime now = DateTime.now();
    DateTime notificationDate = DateTime.parse(startDate).toLocal();

    if (notificationDate.isSameDateAs(now)) {
      return "Today";
    } else if (notificationDate.isSameDateAs(now.add(Duration(days: -1)))) {
    return "Yesterday";
    } else {
    return "Earlier";
    }
    }
}

extension DateCompare on DateTime {
  bool isSameDateAs(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}

