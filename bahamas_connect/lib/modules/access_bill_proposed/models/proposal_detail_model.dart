import 'dart:convert';

import 'bill_proposal_list_model.dart';

class BillProposalDetailModel {
  final int status;
  final String statusText;
  final String message;
  final BillProposalItem? data;
  final int exeTime;

  BillProposalDetailModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory BillProposalDetailModel.fromJson(Map<String, dynamic> json) {
    print(json['data'].runtimeType);
    return BillProposalDetailModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: BillProposalItem.fromJson(json['data'] as Map<String, dynamic>),
      exeTime: json['exeTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusText': statusText,
      'message': message,
      'data': data?.toJson(),
      'exeTime': exeTime,
    };
  }
}

// class BillProposalDetailData {
//   final String title;
//   final String titleId;
//   final String description;
//   final BillProposedBy billProposedBy;
//   final dynamic assignedTo; // Could be null or object later
//   final BillLogs logs;
//   final String status;
//   final bool isDelete;
//   final List<dynamic> media;
//   final List<dynamic> attachments;
//   final String id;
//   final String constituency;
//   final String createdAt;
//   final String updatedAt;
//   final String dateProposed;
//   final String? dateReported;
//
//   BillProposalDetailData({
//     required this.title,
//     required this.titleId,
//     required this.description,
//     required this.billProposedBy,
//     this.assignedTo,
//     required this.logs,
//     required this.status,
//     required this.isDelete,
//     required this.media,
//     required this.attachments,
//     required this.id,
//     required this.constituency,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.dateProposed,
//     this.dateReported,
//   });
//
//   factory BillProposalDetailData.fromJson(Map<String, dynamic> json) {
//     return BillProposalDetailData(
//       title: json['title'] ?? "",
//       titleId: json['title_id'] ?? "",
//       description: json['description'] ?? "",
//       billProposedBy: json['bill_proposed_by'] != null
//           ? BillProposedBy.fromJson(json['bill_proposed_by'])
//           : BillProposedBy.empty(),
//       assignedTo: json['assigned_to'],
//       logs: json['logs'] != null ? BillLogs.fromJson(json['logs']) : BillLogs(created: ""),
//       status: json['status'] ?? "",
//       isDelete: json['is_delete'] ?? false,
//       media: json['media'] ?? [],
//       attachments: json['attachments'] ?? [],
//       id: json['_id'] ?? "",
//       constituency: json['constituency'] ?? "",
//       createdAt: json['created_at'] ?? "",
//       updatedAt: json['updated_at'] ?? "",
//       dateProposed: json['date_proposed'] ?? "",
//       dateReported: json['date_reported'], // Optional
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'title': title,
//       'title_id': titleId,
//       'description': description,
//       'bill_proposed_by': billProposedBy.toJson(),
//       'assigned_to': assignedTo,
//       'logs': logs.toJson(),
//       'status': status,
//       'is_delete': isDelete,
//       'media': media,
//       'attachments': attachments,
//       '_id': id,
//       'constituency': constituency,
//       'created_at': createdAt,
//       'updated_at': updatedAt,
//       'date_proposed': dateProposed,
//       'date_reported': dateReported,
//     };
//   }
// }
// class BillProposedBy {
//   final String name;
//   final String? image;
//   final String? location;
//   final String id;
//
//   BillProposedBy({
//     required this.name,
//     this.image,
//     this.location,
//     required this.id,
//   });
//
//   factory BillProposedBy.fromJson(Map<String, dynamic> json) {
//     return BillProposedBy(
//       name: json['name'] ?? "",
//       image: json['image'],
//       location: json['location'],
//       id: json['_id'] ?? "",
//     );
//   }
//
//   static BillProposedBy empty() {
//     return BillProposedBy(name: "", id: "");
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'name': name,
//       'image': image,
//       'location': location,
//     };
//   }
// }
// class BillLogs {
//   final String created;
//
//   BillLogs({required this.created});
//
//   factory BillLogs.fromJson(Map<String, dynamic> json) {
//     return BillLogs(
//       created: json['created'] ?? "",
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'created': created,
//     };
//   }
// }
