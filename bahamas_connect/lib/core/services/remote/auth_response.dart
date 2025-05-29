// auth_response.dart
class AuthResponse {
  final bool status;
  final String message;
  final User? user;
  final String? token;

  final int exeTime;


  AuthResponse({
    required this.status,
    required this.message,
    this.user,
     this.token,
    required this.exeTime,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      status: json['status'],
      message: json['message'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      token: json['token'],
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'user': user?.toJson(),
      'token': token ?? "",
      'exeTime': exeTime,
    };
  }
}
// class OtpResponse {
//   final bool status;
//   final String message;
//
//   final int exeTime;
//
//   OtpResponse({
//     required this.status,
//     required this.message,
//
//     required this.exeTime,
//   });
//
//   factory OtpResponse.fromJson(Map<String, dynamic> json) {
//     return OtpResponse(
//       status: json['status'],
//       message: json['message'],
//
//       exeTime: json['exeTime'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'status': status,
//       'message': message,
//
//       'exeTime': exeTime,
//     };
//   }
// }

class User {
  // final String uhid;
  final String name;
  final String email;
  final String type;
  final String id;
  final String image;
  final List<String> roles;
  final String approveStatus;
  final String constituencyId;
  final String password;



  User({
    // required this.uhid,
    required this.name,
    required this.email,
    required this.type,
    required this.id,
    required this.image,
    required this.roles,
    required this.approveStatus,
    required this.constituencyId,
    required this.password,

  });

  factory User.fromJson(Map<String, dynamic> json) {
    var roleList = json['roles'] as List;
    List<String> roles = roleList.map((item) => item.toString()).toList();
    return User(
      // uhid: json['uhid'],
      name: json['name'],
      email: json['email'],
      type: json['type'],
      roles: roles,
      approveStatus: json['approve_status'],
      image: json['image'] ?? "",
      constituencyId: json['constituency_id'],
      id: json['_id'],
      password: json['password'],

    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'uhid': uhid,
      'name': name,
      'email': email,
      'type': type,
      'roles': roles,
      'image': image,
      'approve_status': approveStatus,
      'constituency_id': constituencyId,
      '_id': id,
      'password': password,

    };
  }
}