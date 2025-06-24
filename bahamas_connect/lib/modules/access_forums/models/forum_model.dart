class ForumModel {
  final int status;
  final String statusText;
  final String message;
  final ForumData data;
  final int exeTime;

  ForumModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory ForumModel.fromJson(Map<String, dynamic> json) {
    return ForumModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: ForumData.fromJson(json['data']),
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

class ForumData {
  final List<Forum>? docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  ForumData({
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

  factory ForumData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<Forum> forums = docList.map((item) => Forum.fromJson(item)).toList();

    return ForumData(
      docs: json['docs'] !=null ? forums : null,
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

class Forum {
  final String id;
  final String name;
  final String image;
  final ForumConstituency constituencyId;
  final ForumCategory categoryId;
  final String createdBy;
  final String statusTag;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;
  final int totalThreads;
  final int totalMembers;
  final int newThreadCount;
  final dynamic lastCheckedAt;
  final int? totalComments;

  Forum({
    required this.id,
    required this.name,
    required this.image,
    required this.constituencyId,
    required this.categoryId,
    required this.createdBy,
    required this.statusTag,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.totalThreads,
    required this.totalMembers,
    required this.newThreadCount,
    required this.lastCheckedAt ,
    required this.totalComments,
  });

  factory Forum.fromJson(Map<String, dynamic> json) {
    return Forum(
      id: json['_id'],
      name: json['name'],
      image: json['image'],
      constituencyId: json['constituency_id'] != null
          ? ForumConstituency.fromJson(json['constituency_id'])
          : ForumConstituency.empty(),
      categoryId: json['category_id'] != null
          ? ForumCategory.fromJson(json['category_id'])
          : ForumCategory.empty(),
      createdBy: json['created_by'],
      statusTag: json['status_tag'],
      isActive: json['is_active'],
      isDelete: json['is_delete'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
      totalThreads: json['total_threads'],
      totalMembers: json['total_members'],
      newThreadCount: json['new_thread_count'],
      lastCheckedAt: json['last_checked_at'],
      totalComments: json['total_comments'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'image': image,
      'constituency_id': constituencyId.toJson(),
      'category_id': categoryId.toJson(),
      'created_by': createdBy,
      'status_tag': statusTag,
      'is_active': isActive,
      'is_delete': isDelete,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
      'total_threads': totalThreads,
      'total_members': totalMembers,
      'new_thread_count': newThreadCount,
      'total_comments': totalComments,
    };
  }
}

class ForumConstituency {
  final String id;
  final String name;
  final dynamic image;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;

  ForumConstituency({
    required this.id,
    required this.name,
    required this.image,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ForumConstituency.fromJson(Map<String, dynamic> json) {
    return ForumConstituency(
      id: json['_id'],
      name: json['name'],
      image: json['image'],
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
      'name': name,
      'image': image,
      'is_active': isActive,
      'is_delete': isDelete,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
    };
  }

  static ForumConstituency empty() {
    return ForumConstituency(
      id: "",
      name: "",
      image: "",
      isActive: false,
      isDelete: false,
      createdAt: "",
      updatedAt: "",
      v: 0,
    );
  }
}

class ForumCategory {
  final String id;
  final String name;
  final String? image;
  final dynamic order;
  final dynamic description;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;

  ForumCategory({
    required this.id,
    required this.name,
    this.image,
    this.order,
    this.description,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ForumCategory.fromJson(Map<String, dynamic> json) {
    return ForumCategory(
      id: json['_id'],
      name: json['name'],
      image: json['image'],
      order: json['order'],
      description: json['description'],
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
      'name': name,
      'image': image,
      'order': order,
      'description': description,
      'is_active': isActive,
      'is_delete': isDelete,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
    };
  }

  static ForumCategory empty() {
    return ForumCategory(
      id: "",
      name: "",
      isActive: false,
      isDelete: false,
      createdAt: "",
      updatedAt: "",
      v: 0,
      description: "",
      order: "",
      image: "",
    );
  }
}