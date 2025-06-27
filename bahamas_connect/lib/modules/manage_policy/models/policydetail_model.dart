class PolicyDetailModel {
  final int status;
  final String statusText;
  final String message;
  final PolicyDetailData data;
  final int exeTime;

  PolicyDetailModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory PolicyDetailModel.fromJson(Map<String, dynamic> json) {
    return PolicyDetailModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: PolicyDetailData.fromJson(json['data']),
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

class PolicyDetailData {
  final String id;
  final String title;
  final String constituencyId;
  final String content;
  final String? attachment;
  final List<String> categoryTags;
  final String status;
  final bool isActive;
  final bool isDelete;
  final String description;
  final String createdAt;
  final String updatedAt;
  final String effectiveDate;
  final UserDetail userId;
  final int v;

  PolicyDetailData({
    required this.id,
    required this.title,
    required this.constituencyId,
    required this.content,
    this.attachment,
    required this.categoryTags,
    required this.status,
    required this.isActive,
    required this.isDelete,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.effectiveDate,
    required this.userId,
    required this.v,
  });

  factory PolicyDetailData.fromJson(Map<String, dynamic> json) {
    var tagList = json['category_tags'] as List?;
    List<String> tags = tagList?.map((i) => i.toString()).toList() ?? [];

    return PolicyDetailData(
      id: json['_id'] ?? "",
      title: json['title'] ?? "",
      constituencyId: json['constituency_id'] ?? "",
      content: json['content'] ?? "",
      attachment: json['attachment'],
      categoryTags: tags,
      status: json['status'] ?? "",
      isActive: json['is_active'] ?? true,
      isDelete: json['is_delete'] ?? false,
      description: json['description'] ?? "",
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
      effectiveDate: json['effective_date'] ?? "",
      userId: json['user_id'] != null
          ? UserDetail.fromJson(json['user_id'])
          : UserDetail.empty(),
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'constituency_id': constituencyId,
      'content': content,
      'attachment': attachment,
      'category_tags': categoryTags,
      'status': status,
      'is_active': isActive,
      'is_delete': isDelete,
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'effective_date': effectiveDate,
      'user_id': userId.toJson(),
      '__v': v,
    };
  }
}

class UserDetail {
  final String id;
  final String name;
  final String? image;

  UserDetail({required this.id, required this.name, this.image});

  factory UserDetail.fromJson(Map<String, dynamic> json) {
    return UserDetail(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      image: json['image'],
    );
  }

  static UserDetail empty() {
    return UserDetail(id: "", name: "");
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'image': image,
    };
  }
}
