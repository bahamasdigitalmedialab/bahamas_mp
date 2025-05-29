class MpTeamAddEditModel {
  final String email;
  final String name;
  final List<String> roles;

  MpTeamAddEditModel({
    required this.email,
    required this.name,
    required this.roles,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "name": name,
      "roles": roles,
    };
  }

  factory MpTeamAddEditModel.fromJson(Map<String, dynamic> json) {
    var roleList = json['roles'] as List;
    List<String> roles = roleList.map((item) => item.toString()).toList();
    return MpTeamAddEditModel(
      email: json['email'],
      name: json['name'],
      roles: roles,
    );
  }
}