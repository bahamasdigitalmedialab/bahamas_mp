// home_data_model.dart
import 'package:bahamas_connect/modules/issues/models/issue_report_model.dart';

class HomeDataModel {
  final int status;
  final String statusText;
  final String message;
  final HomeData data;
  final int? exeTime;

  HomeDataModel({
    required this.status,
    required this.statusText,
    required this.message,
     required this.data,
     this.exeTime,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    return HomeDataModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: HomeData.fromJson(json['data']),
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

class HomeData {
  final int activeForum;
  final int totalMPTeam;
  final int totalConstituent;
   final List<RecentIssue>? recentTwoReport;
  final List<TodayEvent>? todayEventList;

  HomeData({
    required this.activeForum,
    required this.totalMPTeam,
    required this.totalConstituent,
     this.recentTwoReport,
    this.todayEventList,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) {
    var eventList = json['TodayEventList'] as List;
    List<TodayEvent> events = eventList
        .map((item) => TodayEvent.fromJson(item))
        .toList();
    var recentReport = json['recentTwoReport'] as List;
    List<RecentIssue> reports = recentReport
        .map((item) => RecentIssue.fromJson(item))
        .toList();

    return HomeData(
      activeForum: json['ActiveForum'],
      totalMPTeam: json['totalMPTeam'],
      totalConstituent: json['totalConstituent'],
      recentTwoReport: reports,
      todayEventList: events,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ActiveForum': activeForum,
      'totalMPTeam': totalMPTeam,
      'totalConstituent': totalConstituent,
      'recentTwoReport': recentTwoReport?.map((v) => v.toJson()).toList(),
      'TodayEventList': todayEventList?.map((v) => v.toJson()).toList(),
    };
  }
}

class TodayEvent {
  final String title;
  final String constituencyId;
  final String venue;
  final String status;
  final String time;
  final bool isFeedback;
  final bool isRsvp;
  final String id;
  final String date;
  final String createdAt;
  final String updatedAt;

  TodayEvent({
    required this.title,
    required this.constituencyId,
    required this.venue,
    required this.status,
    required this.time,
    required this.isFeedback,
    required this.isRsvp,
    required this.id,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TodayEvent.fromJson(Map<String, dynamic> json) {
    return TodayEvent(
      title: json['title'],
      constituencyId: json['constituency_id'],
      venue: json['venue'],
      status: json['status'],
      time: json['time'],
      isFeedback: json['is_feedback'],
      isRsvp: json['is_rsvp'],
      id: json['_id'],
      date: json['date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'constituency_id': constituencyId,
      'venue': venue,
      'status': status,
      'time': time,
      'is_feedback': isFeedback,
      'is_rsvp': isRsvp,
      '_id': id,
      'date': date,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
class RecentIssue {
  final String title;
  final String titleid;
  final String status;
  final String id;
  final String dateReported;
  final String updatedAt;

  RecentIssue({
    required this.title,
    required this.titleid,
    required this.status,
    required this.id,
    required this.updatedAt,
    required this.dateReported,
  });

  factory RecentIssue.fromJson(Map<String, dynamic> json) {
    return RecentIssue(
      title: json['title'],
      titleid: json['title_id'],
      status: json['status'],
      id: json['_id'],
      dateReported: json['date_reported'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'constituency_id': titleid,
      'status': status,
      '_id': id,
      'date_reported': dateReported,
      'updated_at': updatedAt,
    };
  }
}