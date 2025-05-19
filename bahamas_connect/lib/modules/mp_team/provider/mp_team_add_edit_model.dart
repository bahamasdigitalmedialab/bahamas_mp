class MpTeamAddEditModel {
  final String email;
  final String name;
  final String role;

  MpTeamAddEditModel({
    required this.email,
    required this.name,
    required this.role,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "name": name,
      "role": role,
    };
  }

  factory MpTeamAddEditModel.fromJson(Map<String, dynamic> json) {
    return MpTeamAddEditModel(
      email: json['email'],
      name: json['name'],
      role: json['role'],
    );
  }
}