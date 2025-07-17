class IssueDetailModel {
  int? status;
  String? statusText;
  String? message;
  IssueDetail? data;
  int? exeTime;

  IssueDetailModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  IssueDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? IssueDetail.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['statusText'] = this.statusText;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['exeTime'] = this.exeTime;
    return data;
  }
}

class IssueDetail {
  String? title;
  String? titleId;
  String? description;
  ReportedBy? reportedBy;
  Logs? logs;
  String? status;
  bool? isDelete;
  dynamic isAnonymous;
  List<String>? media;
  List<String>? attachments;
  String? sId;
  String? assignedTo;
  String? location;
  String? constituency;
  String? dateReported;
  String? updatedAt;

  IssueDetail(
      {this.title,
        this.titleId,
        this.description,
        this.reportedBy,
        this.logs,
        this.status,
        this.isDelete,
        this.isAnonymous,
        this.media,
        this.attachments,
        this.sId,
        this.assignedTo,
        this.location,
        this.constituency,
        this.dateReported,
        this.updatedAt});

  IssueDetail.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    titleId = json['title_id'];
    description = json['description'];
    reportedBy = json['reported_by'] != null
        ? ReportedBy.fromJson(json['reported_by'])
        : null;
    logs = json['logs'] != null ? Logs.fromJson(json['logs']) : null;
    status = json['status'];
    isDelete = json['is_delete'];
    isAnonymous = json['is_anonymous'];
    media = json['media'] != null ? json['media'].cast<String>() : null;
    attachments = json['attachments'].cast<String>();
    sId = json['_id'];
    assignedTo = json['assigned_to'];
    location = json['location'];
    constituency = json['constituency'];
    dateReported = json['date_reported'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['title_id'] = this.titleId;
    data['description'] = this.description;
    if (this.reportedBy != null) {
      data['reported_by'] = this.reportedBy!.toJson();
    }
    if (this.logs != null) {
      data['logs'] = this.logs!.toJson();
    }
    data['status'] = this.status;
    data['is_delete'] = this.isDelete;
    data['is_anonymous'] = this.isAnonymous;
    data['media'] = this.media;
    data['attachments'] = this.attachments;
    data['_id'] = this.sId;
    data['assigned_to'] = this.assignedTo;
    data['location'] = this.location;
    data['constituency'] = this.constituency;
    data['date_reported'] = this.dateReported;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class ReportedBy {
  String? name;
  String? image;
  String? location;
  String? sId;

  ReportedBy({this.name, this.image, this.location, this.sId});

  ReportedBy.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    location = json['location'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = name;
    data['image'] = image;
    data['location'] = this.location;
    data['_id'] = this.sId;
    return data;
  }
}

class Logs {
  String? open;
  String? inProgress;
  dynamic resolved;

  Logs({this.open, this.inProgress, this.resolved});

  Logs.fromJson(Map<String, dynamic> json) {
    open = json['Open'];
    inProgress = json['In Progress'];
    resolved = json['Resolved']; // Note: You had 'resolved' (lowercase), now aligning with JSON key casing
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (open != null) {
      data['Open'] = open;
    }
    if (inProgress != null) {
      data['In Progress'] = inProgress;
    }
    if (resolved != null) {
      data['Resolved'] = resolved;
    }
    return data;
  }
}