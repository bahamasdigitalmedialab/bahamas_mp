class EventListModel {
  final int status;
  final String statusText;
  final String message;
  final EventListData data;
  final int exeTime;

  EventListModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory EventListModel.fromJson(Map<String, dynamic> json) {
    return EventListModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: EventListData.fromJson(json['data']),
      exeTime: json['exeTime'],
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

class EventListData {
  final EventListDocs list;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  EventListData({
    required this.list,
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

  factory EventListData.fromJson(Map<String, dynamic> json) {
    var docList = json['list']['docs'] as List;
    List<Event> events =
    docList.map((item) => Event.fromJson(item)).toList();

    return EventListData(
      list: EventListDocs(docs: events),
      totalDocs: json['list']['totalDocs'],
      limit: json['list']['limit'],
      page: json['list']['page'],
      totalPages: json['list']['totalPages'],
      pagingCounter: json['list']['pagingCounter'],
      hasPrevPage: json['list']['hasPrevPage'],
      hasNextPage: json['list']['hasNextPage'],
      prevPage: json['list']['prevPage'],
      nextPage: json['list']['nextPage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'list': list.toJson(),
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

class EventListDocs {
  final List<Event> docs;

  EventListDocs({required this.docs});

  factory EventListDocs.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<Event> events = docList.map((item) => Event.fromJson(item)).toList();

    return EventListDocs(docs: events);
  }

  Map<String, dynamic> toJson() {
    return {
      'docs': docs.map((v) => v.toJson()).toList(),
      'totalDocs': docs.length,
      'limit': 10,
      'page': 1,
      'totalPages': 1,
      'pagingCounter': 1,
      'hasPrevPage': false,
      'hasNextPage': false,
      'prevPage': null,
      'nextPage': null,
    };
  }
}

class Event {
  final String id;
  final String title;
  final List<String>? image;
  final String description;
  final String constituencyId;
  // final dynamic category; // Could be a String or another object
  final EventCategory? category;

  final String venue;
  final dynamic lat;
  final dynamic lang;
  final String status;
  final String time;
  final bool isFeedback;
  final bool isRsvp;
  final bool isLive;
  final List<dynamic> attendees;
  final bool isActive;
  final bool isDelete;
  final String date;
  final String createdAt;
  final String updatedAt;
  final int v;
  final String createdBy;
  // final EventCreatedBy createdBy;

  Event({
    required this.id,
    required this.title,
    this.image,
    required this.description,
    required this.constituencyId,
    this.category,
    required this.venue,
    required this.lat,
    required this.lang,
    required this.status,
    required this.time,
    required this.isFeedback,
    required this.isRsvp,
    required this.isLive,
    required this.attendees,
    required this.isActive,
    required this.isDelete,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.createdBy,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['_id'],
      title: json['title'],
      image: json['image'] != null ?(json['image'] as List?)?.map((i) => i.toString()).toList() : null,
      description: json['description'] ?? "",
      constituencyId: json['constituency_id'],
      category: json['category'] != null
          ? EventCategory.fromJson(json['category'])
          : null,
      venue: json['venue'],
      lat: json['latitude'],
      lang: json['longitude'],
      status: json['status'],
      time: json['time'],
      isFeedback: json['is_feedback'],
      isRsvp: json['is_rsvp'],
      isLive: json['is_live'],
      attendees: json['attendees'] ?? [],
      isActive: json['is_active'],
      isDelete: json['is_delete'],
      date: json['date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
      createdBy: json['created_by'] != null
          ? json['created_by']
          : '',
      // createdBy: json['created_by'] != null
      //     ? EventCreatedBy.fromJson(json['created_by'])
      //     : EventCreatedBy.empty(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'image': image,
      'description': description,
      'constituency_id': constituencyId,
      // 'category': category,
      'category': category?.toJson(),

      'venue': venue,
      'latitude': lat,
      'longitude': lang,
      'status': status,
      'time': time,
      'is_feedback': isFeedback,
      'is_rsvp': isRsvp,
      'is_live': isLive,
      'attendees': attendees,
      'is_active': isActive,
      'is_delete': isDelete,
      'date': date,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
      'created_by': createdBy,
      // 'created_by': createdBy.toJson(),
    };
  }
}
class EventCategory {
  final String id;
  final String name;

  EventCategory({
    required this.id,
    required this.name,
  });

  factory EventCategory.fromJson(Map<String, dynamic> json) {
    return EventCategory(
      id: json['_id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
    };
  }
}

class EventCreatedBy {
  final String id;
  final String name;
  final String? mobileNumber;
  final String? countryCode;
  final String email;
  // final String? otp;

  final dynamic workingIn;
  final dynamic workingOut;
  final String? userImage;
  final dynamic city;
  final dynamic country;
  final dynamic area;
  final String? constituencyId;
  final dynamic location;
  final dynamic latitude;
  final dynamic longitude;
  final bool isActive;
  final bool isVerify;
  final bool isDelete;
  final bool isOtpVerify;
  final String type;
  final dynamic deviceToken;
  final dynamic deviceType;
  final dynamic addedBy;
  final String approveStatus;
  final String verificationStatus;
  final List<dynamic> permission;
  final List<dynamic> countryId;
  final String password;
  final String createdAt;
  final String updatedAt;
  final int v;
  final bool isBlock;
  final bool isWarn;

  EventCreatedBy({
    required this.id,
    required this.name,
    this.mobileNumber,
    this.countryCode,
    required this.email,
    // this.otp,
    this.workingIn,
    this.workingOut,
    this.userImage,
    this.city,
    this.country,
    this.area,
    required this.constituencyId,
    this.location,
    this.latitude,
    this.longitude,
    required this.isActive,
    required this.isVerify,
    required this.isDelete,
    required this.isOtpVerify,
    required this.type,
    this.deviceToken,
    this.deviceType,
    this.addedBy,
    required this.approveStatus,
    required this.verificationStatus,
    required this.permission,
    required this.countryId,
    required this.password,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.isBlock,
    required this.isWarn,
  });

  factory EventCreatedBy.fromJson(Map<String, dynamic> json) {
    return EventCreatedBy(
      id: json['_id'],
      name: json['name'],
      mobileNumber: json['mobile_number'],
      countryCode: json['country_code'],
      email: json['email'],
      // otp: json['otp'],
      workingIn: json['working_in'],
      workingOut: json['working_out'],
      userImage: json['image'],
      city: json['city'],
      country: json['country'],
      area: json['area'],
      constituencyId: json['constituency_id'],
      location: json['location'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      isActive: json['is_active'],
      isVerify: json['is_verify'],
      isDelete: json['is_delete'],
      isOtpVerify: json['is_otp_verify'],
      type: json['type'],
      deviceToken: json['device_token'],
      deviceType: json['device_type'],
      addedBy: json['added_by'],
      approveStatus: json['approve_status'],
      verificationStatus: json['Verification_status'],
      permission: json['permission'] ?? [],
      countryId: json['country_id'] ?? [],
      password: json['password'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
      isBlock: json['is_block'],
      isWarn: json['is_warn'],
    );
  }

  static EventCreatedBy empty() {
    return EventCreatedBy(
      id: "",
      name: "",
      mobileNumber: "",
      countryCode: "",
      email: "",
      // otp: "",
      workingIn: "",
      workingOut: "",
      userImage: "",
      city: "",
      country: "",
      area: "",
      constituencyId: "",
      location: "",
      latitude: "",
      longitude: "",
      isActive: false,
      isVerify: false,
      isDelete: false,
      isOtpVerify: false,
      type: "",
      password: "",
      createdAt: "",
      updatedAt: "",
      v: 0,
      isBlock: false,
      isWarn: false,
      permission: [],
      countryId: [],
      approveStatus: "",
      verificationStatus: "",
      deviceToken: "",
      deviceType: "",
      addedBy: "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'mobile_number': mobileNumber,
      'country_code': countryCode,
      'email': email,
      // 'otp': otp,
      'working_in': workingIn,
      'working_out': workingOut,
      'image': userImage,
      'city': city,
      'country': country,
      'area': area,
      'constituency_id': constituencyId,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'is_active': isActive,
      'is_verify': isVerify,
      'is_delete': isDelete,
      'is_otp_verify': isOtpVerify,
      'type': type,
      'device_token': deviceToken,
      'device_type': deviceType,
      'added_by': addedBy,
      'approve_status': approveStatus,
      'Verification_status': verificationStatus,
      'permission': permission,
      'country_id': countryId,
      'password': password,
      'created_at': createdAt,
      'updated_at': updatedAt,
      '__v': v,
      'is_block': isBlock,
      'is_warn': isWarn,
    };
  }
}