class BillProposalModel {
  final int status;
  final String statusText;
  final String message;
  final BillProposalData data;
  final int exeTime;

  BillProposalModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory BillProposalModel.fromJson(Map<String, dynamic> json) {
    return BillProposalModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: BillProposalData.fromJson(json['data']),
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
class BillProposalData {
  final List<BillProposalItem> docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  BillProposalData({
    required this.docs,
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

  factory BillProposalData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<BillProposalItem> docs = docList.map((item) => BillProposalItem.fromJson(item)).toList();

    return BillProposalData(
      docs: docs,
      totalDocs: json['totalDocs'],
      limit: json['limit'],
      page: json['page'],
      totalPages: json['totalPages'],
      pagingCounter: json['pagingCounter'],
      hasPrevPage: json['hasPrevPage'],
      hasNextPage: json['hasNextPage'],
      prevPage: json['prevPage'],
      nextPage: json['nextPage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'docs': docs.map((v) => v.toJson()).toList(),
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
class BillProposalItem {
  final String id;
  final String title;
  final String titleId;
  final String description;
  final BillProposedBy billProposedBy;
  final dynamic assignedTo; // Could be null or another object later
  final String constituency;
  final BillLogs logs;
  final String location;
  final String status;
  final bool isDelete;
  final List<dynamic> media;
  final List<dynamic> attachments;
  final String createdAt;
  final String updatedAt;
  final String dateProposed;

  BillProposalItem({
    required this.id,
    required this.title,
    required this.titleId,
    required this.description,
    required this.billProposedBy,
    this.assignedTo,
    required this.constituency,
    required this.logs,
    required this.location,
    required this.status,
    required this.isDelete,
    required this.media,
    required this.attachments,
    required this.createdAt,
    required this.updatedAt,
    required this.dateProposed,
  });

  factory BillProposalItem.fromJson(Map<String, dynamic> json) {
    final logsJson = json['logs'];
    final logDate = logsJson != null && logsJson.containsKey('created')
        ? logsJson['created']
        : "N/A";

    return BillProposalItem(
      id: json['_id'] ?? "",
      title: json['title'] ?? "",
      titleId: json['title_id'] ?? "",
      description: json['description'] ?? "",
      billProposedBy: json['bill_proposed_by'] != null
          ? BillProposedBy.fromJson(json['bill_proposed_by'])
          : BillProposedBy.empty(),
      assignedTo: json['assigned_to'],
      constituency: json['constituency'] ?? "",
      logs: BillLogs(created: logDate),
      status: json['status'] ?? "Unknown",
      isDelete: json['is_delete'] ?? false,
      location: json['location'] ??  "No Location Found",
      media: json['media'] ?? [],
      attachments: json['attachments'] ?? [],
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
      dateProposed: json['date_proposed'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'title_id': titleId,
      'description': description,
      'bill_proposed_by': billProposedBy.toJson(),
      'assigned_to': assignedTo,
      'constituency': constituency,
      'logs': logs.toJson(),
      'location': location,
      'status': status,
      'is_delete': isDelete,
      'media': media,
      'attachments': attachments,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'date_proposed': dateProposed,
    };
  }
}
class BillProposedBy {
  final String id;
  final String image;
  final String name;

  BillProposedBy({required this.id,
    required this.image,
    required this.name, });

  factory BillProposedBy.fromJson(Map<String, dynamic> json) {
    return BillProposedBy(
      id: json['_id'] ?? "",
      image: json['image'],
      name: json['name'] ?? "",
    );
  }

  static BillProposedBy empty() {
    return BillProposedBy(id: "", image: "", name: '');
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'image': image,
      'name': name,
    };
  }
}
class BillLogs {
  final String created;

  BillLogs({required this.created});

  Map<String, dynamic> toJson() {
    return {
      'created': created,
    };
  }
}