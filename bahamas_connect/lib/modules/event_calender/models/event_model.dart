import 'dart:convert';

class EventDetailModel {
  final int status;
  final String statusText;
  final String message;
  final EventData? data;
  final int exeTime;

  EventDetailModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory EventDetailModel.fromJson(Map<String, dynamic> json) {
    return EventDetailModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],

      data: json['data']!= null ? EventData.fromJson(json['data']): null,
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusText': statusText,
      'message': message,
      'data':data,
      'exeTime': exeTime,
    };
  }
}

class EventData {
  final EventDetailData event;
  final List<dynamic> feedbackSummary;

  EventData({required this.event, required this.feedbackSummary});

  factory EventData.fromJson(Map<String, dynamic> json) {
    return EventData(
      event: EventDetailData.fromJson(json['event']),
      feedbackSummary: json['feedback_summary'] ?? [],
    );
  }
}


class EventDetailData {
  final String id;
  final String title;
  final List<dynamic> image;
  final String? description;
  final String constituencyId;
  final dynamic category; // Could be null or another object
  final String venue;
  final dynamic latitude;
  final dynamic longitude;
  final String status;

  // final EventCreatedBy createdBy;
  final String time;
  final bool isFeedback;
  final bool isRsvp;
  final List<dynamic> attendees;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;
  final String date;

  EventDetailData({
    required this.id,
    required this.title,
    required this.image,
    this.description,
    required this.constituencyId,
    this.category,
    required this.venue,
    this.latitude,
    this.longitude,
    required this.status,
    // required this.createdBy,
    required this.time,
    required this.isFeedback,
    required this.isRsvp,
    required this.attendees,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.date,
  });

  factory EventDetailData.fromJson(Map<String, dynamic> json) {
    return EventDetailData(
      id: json['_id'] ?? "",
      title: json['title'],
      image: json['image'] ?? [],
      description: json['description'],
      constituencyId: json['constituency_id'] ?? "",
      category: json['category'],
      venue: json['venue'] ?? "",
      latitude: json['latitude'],
      longitude: json['longitude'],
      status: json['status'] ?? "",
      // createdBy: json['created_by'] != null
      //     ? EventDetailCreatedBy.fromJson(json['created_by'])
      //     : EventDetailCreatedBy.empty(),
      time: json['time'] ?? "",
      isFeedback: json['is_feedback'] ?? false,
      isRsvp: json['is_rsvp'] ?? false,
      attendees: json['attendees'] ?? [],
      isActive: json['is_active'] ?? false,
      isDelete: json['is_delete'] ?? false,
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
      v: json['__v'] ?? 0,
      date: json['date'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'image': image,
      'description': description,
      'constituency_id': constituencyId,
      'category': category,
      'venue': venue,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      // 'created_by': createdBy.toJson(),
      'time': time,
      'is_feedback': isFeedback,
      'is_rsvp': isRsvp,
      'attendees': attendees,
      'is_active': isActive,
      'is_delete': isDelete,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
      'date': date,
    };
  }

  static EventDetailData empty() {
    return EventDetailData(
      title: "",
      image: [],
      description: null,
      constituencyId: "",
      category: null,
      venue: "",
      latitude: null,
      longitude: null,
      status: "",

      time: "",
      isFeedback: false,
      isRsvp: false,
      attendees: [],
      isActive: true,
      isDelete: false,
      id: "",
      date: "",
      createdAt: "",
      updatedAt: "",
      v: 0,
    );
  }
}
// class EventDetailCreatedBy {
//   final String name;
//   final dynamic mobileNumber;
//   final dynamic countryCode;
//   final String email;
//   final int otp;
//   final dynamic workingIn;
//   final dynamic workingOut;
//   final dynamic image;
//   final List<dynamic> roles;
//   final dynamic city;
//   final dynamic country;
//   final dynamic area;
//   final dynamic location;
//   final dynamic latitude;
//   final dynamic longitude;
//   final bool isActive;
//   final bool isVerify;
//   final bool isDelete;
//   final bool isBlock;
//   final bool isWarn;
//   final bool isOtpVerify;
//   final String type;
//   final dynamic lastLogin;
//   final String deviceToken;
//   final dynamic deviceType;
//   final dynamic addedBy;
//   final String approveStatus;
//   final String verificationStatus;
//   final List<dynamic> countryId;
//   final dynamic fcmToken;
//   final dynamic otpExpiryTime;
//   final dynamic bio;
//   final String id;
//   final String password;
//   final String updatedAt;
//   final int verificationCode;
//   final String profilePic;
//   final String profilePicName;
//   final int age;
//   final String deviceTypeUser;
//   final String gender;
//   final bool isApprove;
//   final bool isVerifyUser;
//   final String loginType;
//   final bool isNotificationOn;
//   final List<dynamic> sports;
//   final EventDetailPreferences preferences;
//   final List<dynamic> document;
//   final bool isCollector;
//   final String language;
//   final List<dynamic> permission;
//   final String uhid;
//   final String userLanguage;
//
//   EventDetailCreatedBy({
//     required this.name,
//     this.mobileNumber,
//     this.countryCode,
//     required this.email,
//     required this.otp,
//     this.workingIn,
//     this.workingOut,
//     this.image,
//     required this.roles,
//     this.city,
//     this.country,
//     this.area,
//     this.location,
//     this.latitude,
//     this.longitude,
//     required this.isActive,
//     required this.isVerify,
//     required this.isDelete,
//     required this.isBlock,
//     required this.isWarn,
//     required this.isOtpVerify,
//     required this.type,
//     this.lastLogin,
//     required this.deviceToken,
//     this.deviceType,
//     this.addedBy,
//     required this.approveStatus,
//     required this.verificationStatus,
//     required this.countryId,
//     this.fcmToken,
//     this.otpExpiryTime,
//     this.bio,
//     required this.id,
//     required this.password,
//     required this.updatedAt,
//     required this.verificationCode,
//     required this.profilePic,
//     required this.profilePicName,
//     required this.age,
//     required this.deviceTypeUser,
//     required this.gender,
//     required this.isApprove,
//     required this.isVerifyUser,
//     required this.loginType,
//     required this.isNotificationOn,
//     required this.sports,
//     required this.preferences,
//     required this.document,
//     required this.isCollector,
//     required this.language,
//     required this.permission,
//     required this.uhid,
//     required this.userLanguage,
//   });

  // factory EventDetailCreatedBy.fromJson(Map<String, dynamic> json) {
  //   return EventDetailCreatedBy(
  //     name: json['name'] ?? "",
  //     mobileNumber: json['mobile_number'],
  //     countryCode: json['country_code'],
  //     email: json['email'] ?? "",
  //     otp: json['otp'] ?? 0,
  //     workingIn: json['working_in'],
  //     workingOut: json['working_out'],
  //     image: json['image'],
  //     roles: json['roles'] ?? [],
  //     city: json['city'],
  //     country: json['country'],
  //     area: json['area'],
  //     location: json['location'],
  //     latitude: json['latitude'],
  //     longitude: json['longitude'],
  //     isActive: json['is_active'] ?? false,
  //     isVerify: json['is_verify'] ?? false,
  //     isDelete: json['is_delete'] ?? false,
  //     isBlock: json['is_block'] ?? false,
  //     isWarn: json['is_warn'] ?? false,
  //     isOtpVerify: json['is_otp_verify'] ?? false,
  //     type: json['type'] ?? "",
  //     lastLogin: json['last_login'],
  //     deviceToken: json['device_token'] ?? "",
  //     deviceType: json['device_type'],
  //     addedBy: json['added_by'],
  //     approveStatus: json['approve_status'] ?? "",
  //     verificationStatus: json['Verification_status'] ?? "",
  //     countryId: json['country_id'] ?? [],
  //     fcmToken: json['fcm_token'],
  //     otpExpiryTime: json['otp_expiry_time'],
  //     bio: json['bio'],
  //     id: json['_id'] ?? "",
  //     password: json['password'] ?? "",
  //     updatedAt: json['updated_at'] ?? "",
  //     verificationCode: json['verification_code'] ?? 0,
  //     profilePic: json['profilePic'] ?? "",
  //     profilePicName: json['profilePicName'] ?? "",
  //     age: json['age'] ?? 0,
  //     deviceTypeUser: json['deviceType'] ?? "",
  //     gender: json['gender'] ?? "",
  //     isApprove: json['isApprove'] ?? false,
  //     isVerifyUser: json['isVerify'] ?? false,
  //     loginType: json['loginType'] ?? "",
  //     isNotificationOn: json['is_notification_on'] ?? false,
  //     sports: json['sports'] ?? [],
  //     preferences: json['preferences'] != null
  //         ? EventDetailPreferences.fromJson(json['preferences'])
  //         : EventDetailPreferences.empty(),
  //     document: json['document'] ?? [],
  //     isCollector: json['is_collector'] ?? false,
  //     language: json['language'] ?? "",
  //     permission: json['permission'] ?? [],
  //     uhid: json['uhid'] ?? "",
  //     userLanguage: json['user_language'] ?? "",
  //   );
  // }

  // static EventDetailCreatedBy empty() {
  //   return EventDetailCreatedBy(
  //     name: "",
  //     mobileNumber: "",
  //     countryCode: "",
  //     email: "",
  //     otp: 0,
  //     workingIn: "",
  //     workingOut: "",
  //     image: "",
  //     roles: [],
  //     city: "",
  //     country: "",
  //     area: "",
  //     location: "",
  //     latitude: "",
  //     longitude: "",
  //     isActive: false,
  //     isVerify: false,
  //     isDelete: false,
  //     isBlock: false,
  //     isWarn: false,
  //     isOtpVerify: false,
  //     type: "",
  //     lastLogin: "",
  //     deviceToken: "",
  //     deviceType: "",
  //     addedBy: "",
  //     approveStatus: "",
  //     verificationStatus: "",
  //     countryId: [],
  //     fcmToken: "",
  //     otpExpiryTime: "",
  //     bio: "",
  //     id: "",
  //     password: "",
  //     updatedAt: "",
  //     verificationCode: 0,
  //     profilePic: "",
  //     profilePicName: "",
  //     age: 0,
  //     deviceTypeUser: "",
  //     gender: "",
  //     isApprove: false,
  //     isVerifyUser: false,
  //     loginType: "",
  //     isNotificationOn: false,
  //     sports: [],
  //     preferences: EventDetailPreferences.empty(),
  //     document: [],
  //     isCollector: false,
  //     language: "",
  //     permission: [],
  //     uhid: "",
  //     userLanguage: "",
  //   );
  // }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'name': name,
  //     'mobile_number': mobileNumber,
  //     'country_code': countryCode,
  //     'email': email,
  //     'otp': otp,
  //     'working_in': workingIn,
  //     'working_out': workingOut,
  //     'image': image,
  //     'roles': roles,
  //     'city': city,
  //     'country': country,
  //     'area': area,
  //     'location': location,
  //     'latitude': latitude,
  //     'longitude': longitude,
  //     'is_active': isActive,
  //     'is_verify': isVerify,
  //     'is_delete': isDelete,
  //     'is_block': isBlock,
  //     'is_warn': isWarn,
  //     'is_otp_verify': isOtpVerify,
  //     'type': type,
  //     'last_login': lastLogin,
  //     'device_token': deviceToken,
  //     'device_type': deviceType,
  //     'added_by': addedBy,
  //     'approve_status': approveStatus,
  //     'Verification_status': verificationStatus,
  //     'country_id': countryId,
  //     'fcm_token': fcmToken,
  //     'otp_expiry_time': otpExpiryTime,
  //     'bio': bio,
  //     '_id': id,
  //     'password': password,
  //     'updated_at': updatedAt,
  //     'verification_code': verificationCode,
  //     'profilePic': profilePic,
  //     'profilePicName': profilePicName,
  //     'age': age,
  //     'deviceType': deviceTypeUser,
  //     'gender': gender,
  //     'isApprove': isApprove,
  //     'isVerify': isVerifyUser,
  //     'loginType': loginType,
  //     'is_notification_on': isNotificationOn,
  //     'sports': sports,
  //     // 'preferences': preferences.toJson(),
  //     'document': document,
  //     'is_collector': isCollector,
  //     'language': language,
  //     'permission': permission,
  //     'uhid': uhid,
  //     'user_language': userLanguage,
  //   };
  // }
// }

// class EventDetailPreferences {
//   final double latitude;
//   final double longitude;
//   final int radius;
//   final List<dynamic> skillLevels;
//   final List<dynamic> sportIds;
//   final List<dynamic> timeSlots;
//   final String updatedAt;
//
//   EventDetailPreferences({
//     required this.latitude,
//     required this.longitude,
//     required this.radius,
//     required this.skillLevels,
//     required this.sportIds,
//     required this.timeSlots,
//     required this.updatedAt,
//   });
//
//   factory EventDetailPreferences.fromJson(Map<String, dynamic> json) {
//     return EventDetailPreferences(
//       latitude: json['latitude']?.toDouble() ?? 0.0,
//       longitude: json['longitude']?.toDouble() ?? 0.0,
//       radius: json['radius'] ?? 0,
//       skillLevels: json['skillLevels'] ?? [],
//       sportIds: json['sportIds'] ?? [],
//       timeSlots: json['timeSlots'] ?? [],
//       updatedAt: json['updated_at'] ?? "",
//     );
//   }
//
//   static EventDetailPreferences empty() {
//     return EventDetailPreferences(
//       latitude: 0.0,
//       longitude: 0.0,
//       radius: 0,
//       skillLevels: [],
//       sportIds: [],
//       timeSlots: [],
//       updatedAt: "",
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'latitude': latitude,
//       'longitude': longitude,
//       'radius': radius,
//       'skillLevels': skillLevels,
//       'sportIds': sportIds,
//       'timeSlots': timeSlots,
//       'updated_at': updatedAt,
//     };
//   }
// }