class EventDetailModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  EventDetailModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  EventDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['statusText'] = this.statusText;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['exeTime'] = this.exeTime;
    return data;
  }
}

class Data {
  Event? event;
  List<FeedbackSummary>? feedbackSummary;

  Data({this.event, this.feedbackSummary});

  Data.fromJson(Map<String, dynamic> json) {
    event = json['event'] != null ? new Event.fromJson(json['event']) : null;
    if (json['feedback_summary'] != null) {
      feedbackSummary = <FeedbackSummary>[];
      json['feedback_summary'].forEach((v) {
        feedbackSummary!.add(new FeedbackSummary.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.event != null) {
      data['event'] = this.event!.toJson();
    }
    if (this.feedbackSummary != null) {
      data['feedback_summary'] =
          this.feedbackSummary!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Event {
  VenueLocation? venueLocation;
  String? title;
  List<dynamic>? image;
  String? description;
  String? constituencyId;
  dynamic category;
  String? venue;
  dynamic latitude;
  dynamic longitude;
  // double? longitude;
  String? status;
  String? createdBy;
  String? time;
  bool? isFeedback;
  bool? isRsvp;
  dynamic isLive;
  bool? isActive;
  bool? isDelete;
  String? sId;
  String? date;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Event(
      {this.venueLocation,
        this.title,
        this.image,
        this.description,
        this.constituencyId,
        this.category,
        this.venue,
        this.latitude,
        this.longitude,
        this.status,
        this.createdBy,
        this.time,
        this.isFeedback,
        this.isRsvp,
        this.isLive,
        this.isActive,
        this.isDelete,
        this.sId,
        this.date,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Event.fromJson(Map<String, dynamic> json) {
    venueLocation = json['venue_location'] != null
        ? new VenueLocation.fromJson(json['venue_location'])
        : null;
    title = json['title'];
    image = json['image']?.cast<String>();
    description = json['description'];
    constituencyId = json['constituency_id'];
    category = json['category'];
    venue = json['venue'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    status = json['status'];
    createdBy = json['created_by'];
    time = json['time'];
    isFeedback = json['is_feedback'];
    isRsvp = json['is_rsvp'];
    isLive = json['is_live'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    sId = json['_id'];
    date = json['date'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.venueLocation != null) {
      data['venue_location'] = this.venueLocation!.toJson();
    }
    data['title'] = this.title;
    data['image'] = this.image;
    data['description'] = this.description;
    data['constituency_id'] = this.constituencyId;
    data['category'] = this.category;
    data['venue'] = this.venue;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['time'] = this.time;
    data['is_feedback'] = this.isFeedback;
    data['is_rsvp'] = this.isRsvp;
    data['is_live'] = this.isLive;
    data['is_active'] = this.isActive;
    data['is_delete'] = this.isDelete;
    data['_id'] = this.sId;
    data['date'] = this.date;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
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
class VenueLocation {
  String? type;
  List<double>? coordinates;

  VenueLocation({this.type, this.coordinates});

  VenueLocation.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<double>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['coordinates'] = this.coordinates;
    return data;
  }
}

class FeedbackSummary {
  String? questionId;
  String? question;
  String? type;
  Map<String, dynamic>? percentages;
  List<dynamic>? responses;

  FeedbackSummary(
      {this.questionId,
        this.question,
        this.type,
        this.percentages,
        this.responses});

  FeedbackSummary.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    question = json['question'];
    type = json['type'];
    percentages = json['percentages'];
    if (json['responses'] != null) {
      responses = <dynamic>[];
      json['responses'].forEach((v) {
        responses!.add(responses);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question_id'] = this.questionId;
    data['question'] = this.question;
    data['type'] = this.type;
    if (this.percentages != null) {
      data['percentages'] = this.percentages!;
    }
    if (this.responses != null) {
      data['responses'] = this.responses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// class Percentages {
//   int? excellent;
//   int? good;
//   int? average;
//   int? poor;
//   int? speakerPresentations;
//   int? networkingOpportunities;
//   int? venueArrangements;
//   int? otherTextBox;
//   int? yes;
//   int? no;
//
//   Percentages(
//       {this.excellent,
//         this.good,
//         this.average,
//         this.poor,
//         this.speakerPresentations,
//         this.networkingOpportunities,
//         this.venueArrangements,
//         this.otherTextBox,
//         this.yes,
//         this.no});
//
//   Percentages.fromJson(Map<String, dynamic> json) {
//     excellent = json['Excellent'];
//     good = json['Good'];
//     average = json['Average'];
//     poor = json['Poor'];
//     speakerPresentations = json['Speaker Presentations'];
//     networkingOpportunities = json['Networking Opportunities'];
//     venueArrangements = json['Venue & arrangements'];
//     otherTextBox = json['Other (Text Box)'];
//     yes = json['Yes'];
//     no = json['No'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Excellent'] = this.excellent;
//     data['Good'] = this.good;
//     data['Average'] = this.average;
//     data['Poor'] = this.poor;
//     data['Speaker Presentations'] = this.speakerPresentations;
//     data['Networking Opportunities'] = this.networkingOpportunities;
//     data['Venue & arrangements'] = this.venueArrangements;
//     data['Other (Text Box)'] = this.otherTextBox;
//     data['Yes'] = this.yes;
//     data['No'] = this.no;
//     return data;
//   }
// }
