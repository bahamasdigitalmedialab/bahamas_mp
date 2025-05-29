class ProfileModel {
  final bool status;
  final String message;
  final String? statusText;
  final int exeTime;
  final UserModel data;
  final String? token;

  ProfileModel({
    required this.status,
    required this.message,
    required this.statusText,
    required this.exeTime,
    required this.data,
    this.token,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      status: json['status'],
      message: json['message'],
      statusText: json['statusText'],
      exeTime: json['exeTime'],
      token: json['token'],
      data: UserModel.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'statusText': statusText,
      'exeTime': exeTime,
      'token': token ?? "",
      'data': data.toJson(),
    };
  }
}

class UserModel {
  final String? name;
  final String? email;
  final String? mobileNumber;
  final String? countryCode;
  final String? image;
  final String? city;
  final String? country;
  final String? area;
  final String constituencyId;
  final String type;
  final String id;
  final String uhid;
  final String password;
  final String createdAt;
  final String updatedAt;

  UserModel({
    this.name,
    this.email,
    this.mobileNumber,
    this.countryCode,
    this.image,
    this.city,
    this.country,
    this.area,
    required this.constituencyId,
    required this.type,
    required this.id,
    required this.uhid,
    required this.password,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobileNumber: json['mobile_number'] as String?,
      countryCode: json['country_code'] as String?,
      image: json['image'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
      area: json['area'] as String?,
      constituencyId: json['constituency_id'] ?? '',
      type: json['type'] ?? '',
      id: json['_id'] ?? '',
      uhid: json['uhid'] ?? '',
      password: json['password'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'mobile_number': mobileNumber,
      'country_code': countryCode,
      'image': image,
      'city': city,
      'country': country,
      'area': area,
      'constituency_id': constituencyId,
      'type': type,
      '_id': id,
      'uhid': uhid,
      'password': password,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}