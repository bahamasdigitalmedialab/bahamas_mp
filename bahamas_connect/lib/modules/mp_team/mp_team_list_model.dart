// mp_team_list_model.dart
class MpTeamListModel {
  final int status;
  final String statusText;
  final String message;
  final MpTeamData data;
  final int exeTime;

  MpTeamListModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory MpTeamListModel.fromJson(Map<String, dynamic> json) {
    return MpTeamListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      exeTime: json['exeTime'],
      data: MpTeamData.fromJson(json['data']),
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

class MpTeamData {
  final List<MpTeam> docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  MpTeamData({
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

  factory MpTeamData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<MpTeam> teamList =
    docList.map((item) => MpTeam.fromJson(item)).toList();

    return MpTeamData(
      docs: teamList,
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
      'docs': docs.map((v) => v.toJson()).toList(),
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

class MpTeam {
  final String id;
  final String name;
  final String email;
  final String type;
  final String? lastLogin;
  final List<String> roles;
  final bool isActive;
  // final String uhid;
  final dynamic constituencyId;
  final String createdAt;
  final String updatedAt;

  MpTeam({
    required this.id,
    required this.name,
    required this.email,
    required this.type,
    this.lastLogin,
    required this.roles,
    required this.isActive,
    // required this.uhid,
     this.constituencyId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MpTeam.fromJson(Map<String, dynamic> json) {
    var roleList = json['roles'] as List;
    List<String> roles = roleList.map((item) => item.toString()).toList();
    return MpTeam(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      type: json['type'],
      lastLogin: json['last_login'],
      roles: roles,
      isActive: json['is_active'],
      // uhid: json['uhid'],
      constituencyId: json['constituency_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'type': type,
      'last_login': lastLogin,
      'roles': roles,
      // 'uhid': uhid,
      'constituency_id': constituencyId,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}