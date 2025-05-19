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
  final String approveStatus;
  final String password;


  User({
    // required this.uhid,
    required this.name,
    required this.email,
    required this.type,
    required this.id,
    required this.approveStatus,
    required this.password,

  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      // uhid: json['uhid'],
      name: json['name'],
      email: json['email'],
      type: json['type'],
      approveStatus: json['approve_status'],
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
      'approve_status': approveStatus,
      '_id': id,
      'password': password,

    };
  }
}