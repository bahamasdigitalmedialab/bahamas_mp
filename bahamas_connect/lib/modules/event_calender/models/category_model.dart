// category_model.dart
class CategoryModel {
  final bool status;
  final String message;
  final int exeTime;
  final List<Category> data;

  CategoryModel({
    required this.status,
    required this.message,
    required this.exeTime,
    required this.data,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    var dataList = json['data'] as List;
    List<Category> constituencies = dataList
        .map((item) => Category.fromJson(item))
        .toList();

    return CategoryModel(
      status: json['status'],
      message: json['message'],
      exeTime: json['exeTime'],
      data: constituencies,
    );
  }
}

class Category {
  final String id;
  final String name;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;

  Category({
    required this.id,
    required this.name,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['_id'],
      name: json['name'],
      isActive: json['is_active'],
      isDelete: json['is_delete'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
    );
  }
}