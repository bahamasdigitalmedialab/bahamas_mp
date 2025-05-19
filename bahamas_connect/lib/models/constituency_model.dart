// constituency_model.dart
class ConstituencyModel {
  final bool status;
  final String message;
  final int exeTime;
  final List<Constituency> data;

  ConstituencyModel({
    required this.status,
    required this.message,
    required this.exeTime,
    required this.data,
  });

  factory ConstituencyModel.fromJson(Map<String, dynamic> json) {
    var dataList = json['data'] as List;
    List<Constituency> constituencies = dataList
        .map((item) => Constituency.fromJson(item))
        .toList();

    return ConstituencyModel(
      status: json['status'],
      message: json['message'],
      exeTime: json['exeTime'],
      data: constituencies,
    );
  }
}

class Constituency {
  final String id;
  final String name;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;

  Constituency({
    required this.id,
    required this.name,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Constituency.fromJson(Map<String, dynamic> json) {
    return Constituency(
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