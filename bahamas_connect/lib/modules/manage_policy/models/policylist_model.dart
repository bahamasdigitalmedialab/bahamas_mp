class PolicyListModel {
  final int status;
  final String statusText;
  final String message;
  final PolicyListData data;
  final int exeTime;

  PolicyListModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory PolicyListModel.fromJson(Map<String, dynamic> json) {
    print(json['data']['docs'].first);
    return PolicyListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: PolicyListData.fromJson(json['data']),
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

class PolicyListData {
  final List<PolicyItem> docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  PolicyListData({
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

  factory PolicyListData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List?;
    List<PolicyItem> policies =
        docList?.map((item) => PolicyItem.fromJson(item)).toList() ?? [];

    return PolicyListData(
      docs: policies,
      totalDocs: json['totalDocs'] ?? 0,
      limit: json['limit'] ?? 10,
      page: json['page'] ?? 1,
      totalPages: json['totalPages'] ?? 0,
      pagingCounter: json['pagingCounter'] ?? 1,
      hasPrevPage: json['hasPrevPage'] ?? false,
      hasNextPage: json['hasNextPage'] ?? false,
      prevPage: json['prevPage'],
      nextPage: json['nextPage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'docs': docs.map((p) => p.toJson()).toList(),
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

class PolicyItem {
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

  PolicyItem({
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

  factory PolicyItem.fromJson(Map<String, dynamic> json) {
    var categoryList = json['category_tags'] as List?;
    List<String> tags = categoryList?.map((i) => i.toString()).toList() ?? [];

    return PolicyItem(
      id: json['_id'] ?? "",
      title: json['title'] ?? "",
      constituencyId: json['constituency_id'] ?? "",
      content: json['content'] ?? "",
      attachment: json['attachment'],
      categoryTags: tags,
      status: json['status'] ?? "",
      isActive: json['is_active'] ?? false,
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
