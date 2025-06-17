class ContentModel {
  final bool status;
  final String message;
  final ContentData data;
  final int exeTime;

  ContentModel({
    required this.status,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    return ContentModel(
      status: json['status'] ?? false,
      message: json['message'] ?? "",
      data: json['data'] != null ? ContentData.fromJson(json['data']) : ContentData.empty(),
      exeTime: json['exeTime'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.toJson(),
      'exeTime': exeTime,
    };
  }
}
class ContentData {
  final String description;
  final bool isActive;
  final bool isDelete;
  final String id;
  final String type;
  final String slug;
  final String name;
  final String createdAt;
  final String updatedAt;
  final int v;

  ContentData({
    required this.description,
    required this.isActive,
    required this.isDelete,
    required this.id,
    required this.type,
    required this.slug,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) {
    return ContentData(
      description: json['description'] ?? "",
      isActive: json['is_active'] ?? true,
      isDelete: json['is_delete'] ?? false,
      id: json['_id'] ?? "",
      type: json['type'] ?? "",
      slug: json['slug'] ?? "",
      name: json['name'] ?? "",
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
      v: json['__v'] ?? 0,
    );
  }

  static ContentData empty() {
    return ContentData(
      description: "",
      isActive: false,
      isDelete: false,
      id: "",
      type: "",
      slug: "",
      name: "",
      createdAt: "",
      updatedAt: "",
      v: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'is_active': isActive,
      'is_delete': isDelete,
      '_id': id,
      'type': type,
      'slug': slug,
      'name': name,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
    };
  }
}