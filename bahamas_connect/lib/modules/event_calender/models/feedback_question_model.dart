class FeedbackListModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  FeedbackListModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  FeedbackListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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

class Data {
  List<Data1>? data1;

  Data({this.data1});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data1 = <Data1>[];
      json['data'].forEach((v) {
        data1!.add(new Data1.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data1 != null) {
      data['data'] = this.data1!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data1 {
  String? eventId;
  String? createdBy;
  bool? isActive;
  bool? isDelete;
  String? sId;
  dynamic qna;
  // List<Qna> qna;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data1(
      {this.eventId,
        this.createdBy,
        this.isActive,
        this.isDelete,
        this.sId,
        required this.qna,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data1.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
    createdBy = json['created_by'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    sId = json['_id'];
    if (json['qna'] != null) {
      qna = <Qna>[];
      json['qna'].forEach((v) {
        qna.add(new Qna.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['event_id'] = this.eventId;
    data['created_by'] = this.createdBy;
    data['is_active'] = this.isActive;
    data['is_delete'] = this.isDelete;
    data['_id'] = this.sId;
    if (this.qna != null) {
      data['qna'] = this.qna!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Qna {
  String? question;
  String? type;
  List<String>? option;
  String? sId;

  Qna({this.question, this.type, this.option, this.sId});

  Qna.fromJson(Map<String, dynamic> json) {
    question = json['question'];
    type = json['type'];
    option = json['option'].cast<String>();
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question'] = this.question;
    data['type'] = this.type;
    data['option'] = this.option;
    data['_id'] = this.sId;
    return data;
  }
}
