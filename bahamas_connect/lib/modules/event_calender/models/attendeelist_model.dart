class AttendeeListModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  AttendeeListModel({
    this.status,
    this.statusText,
    this.message,
    this.data,
    this.exeTime,
  });

  AttendeeListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    dataMap['status'] = status;
    dataMap['statusText'] = statusText;
    dataMap['message'] = message;
    if (data != null) {
      dataMap['data'] = data!.toJson();
    }
    dataMap['exeTime'] = exeTime;
    return dataMap;
  }
}
class Data {
  ListModel? list;

  Data({this.list});

  Data.fromJson(Map<String, dynamic> json) {
    list = json['list'] != null ? ListModel.fromJson(json['list']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    if (list != null) {
      dataMap['list'] = list!.toJson();
    }
    return dataMap;
  }
}
class ListModel {
  List<Attendee> docs = [];
  int? totalDocs;
  int? limit;
  int? page;
  int? totalPages;
  int? pagingCounter;
  bool? hasPrevPage;
  bool? hasNextPage;
  dynamic prevPage;
  dynamic nextPage;

  ListModel({
    required this.docs,
    this.totalDocs,
    this.limit,
    this.page,
    this.totalPages,
    this.pagingCounter,
    this.hasPrevPage,
    this.hasNextPage,
    this.prevPage,
    this.nextPage,
  });

  ListModel.fromJson(Map<String, dynamic> json) {
    if (json['docs'] != null) {
      docs = <Attendee>[];
      json['docs'].forEach((v) {
        docs.add(Attendee.fromJson(v));
      });
    }
    totalDocs = json['totalDocs'];
    limit = json['limit'];
    page = json['page'];
    totalPages = json['totalPages'];
    pagingCounter = json['pagingCounter'];
    hasPrevPage = json['hasPrevPage'];
    hasNextPage = json['hasNextPage'];
    prevPage = json['prevPage'];
    nextPage = json['nextPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};
    if (docs.isNotEmpty) {
      dataMap['docs'] = docs.map((v) => v.toJson()).toList();
    }
    dataMap['totalDocs'] = totalDocs;
    dataMap['limit'] = limit;
    dataMap['page'] = page;
    dataMap['totalPages'] = totalPages;
    dataMap['pagingCounter'] = pagingCounter;
    dataMap['hasPrevPage'] = hasPrevPage;
    dataMap['hasNextPage'] = hasNextPage;
    dataMap['prevPage'] = prevPage;
    dataMap['nextPage'] = nextPage;
    return dataMap;
  }
}
class Attendee {
  String? userId;
  String? name;
  String? email;
  String? profile;
  String? joinedAt;

  Attendee({
    this.userId,
    this.name,
    this.email,
    this.profile,
    this.joinedAt,
  });

  Attendee.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    email = json['email'];
    profile = json['profile'];
    joinedAt = json['joined_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['user_id'] = userId;
    data['name'] = name;
    data['email'] = email;
    data['profile'] = profile;
    data['joined_at'] = joinedAt;
    return data;
  }
}