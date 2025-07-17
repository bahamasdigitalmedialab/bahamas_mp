class IssueReportModel {
  final int status;
  final String statusText;
  final String message;
  final IssueReportData data;
  final int exeTime;

  IssueReportModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory IssueReportModel.fromJson(Map<String, dynamic> json) {
    return IssueReportModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: IssueReportData.fromJson(json['data']),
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

class IssueReportData {
  final List<IssueReport>? docs;
  final int totalDocs;
  final int limit;
  final int page;
  final int totalPages;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final dynamic prevPage;
  final dynamic nextPage;

  IssueReportData({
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

  factory IssueReportData.fromJson(Map<String, dynamic> json) {
    var docList = json['docs'] as List;
    List<IssueReport>? reports =  docList.map((item) => IssueReport.fromJson(item)).toList();

    return IssueReportData(
      docs: json['docs']!= null  ?reports : null,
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
      'docs': docs?.map((v) => v.toJson()).toList(),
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

class IssueReport {
  final String id;
  final String title;
  final String description;
  final String reportedById;
  final String reportedByName;
  final String? assignedTo;
  final String constituencyId;
  final String status;
  final List<dynamic> media;
  final List<dynamic> attachments;
  final String dateReported;
  final String titleId;
  final String updatedAt;
  final bool isDelete;
  final bool isAnonymous;

  IssueReport({
    required this.id,
    required this.title,
    required this.description,
    required this.reportedById,
    required this.reportedByName,
     this.assignedTo = "",
    required this.constituencyId,
    required this.status,
    required this.media,
    required this.attachments,
    required this.dateReported,
    required this.titleId,
    required this.updatedAt,
    required this.isDelete,
    required this.isAnonymous,
  });

  factory IssueReport.fromJson(Map<String, dynamic> json) {
    final reportedBy = json['reported_by'] as Map<String, dynamic>;

    return IssueReport(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      reportedById: reportedBy['_id'],
      reportedByName: reportedBy['name'],
      assignedTo: json['assigned_to'],
      constituencyId: json['constituency'],
      status: json['status'],
      media: json['media'] ?? [],
      attachments: json['attachments'] ?? [],
      dateReported: json['date_reported'],
      titleId: json['title_id'],
      updatedAt: json['updated_at'],
      isDelete: json['is_delete'],
      isAnonymous: json['is_anonymous'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'reported_by': {
        '_id': reportedById,
        'name': reportedByName,
      },
      'assigned_to': assignedTo,
      'constituency': constituencyId,
      'status': status,
      'media': media,
      'attachments': attachments,
      'date_reported': dateReported,
      'title_id': titleId,
      'updated_at': updatedAt,
      'is_delete': isDelete,
      'is_anonymous': isAnonymous,
    };
  }
}