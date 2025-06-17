class DashboardAnalyticsModel {
  final int status;
  final String statusText;
  final String message;
  final DashboardData data;
  final int exeTime;

  DashboardAnalyticsModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory DashboardAnalyticsModel.fromJson(Map<String, dynamic> json) {
    return DashboardAnalyticsModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: json['data'] != null ? DashboardData.fromJson(json['data']) : DashboardData.empty(),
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
class DashboardData {
  final dynamic topMPTeamMember; // Can be null or another object later
  final List<AnaForumCategory> topForumCategories;
  final List<AnaIssueCategory> topIssueCategories;
  final SurveyStats surveyStats;

  DashboardData({
    this.topMPTeamMember,
    required this.topForumCategories,
    required this.topIssueCategories,
    required this.surveyStats,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    var forumList = json['topForumCategories'] as List;
    List<AnaForumCategory> forums = forumList.map((item) => AnaForumCategory.fromJson(item)).toList();

    var issueList = json['topIssueCategories'] as List;
    List<AnaIssueCategory> issues = issueList.map((item) => AnaIssueCategory.fromJson(item)).toList();

    return DashboardData(
      topMPTeamMember: json['topMPTeamMember'],
      topForumCategories: forums,
      topIssueCategories: issues,
      surveyStats: json['surveyStats'] != null
          ? SurveyStats.fromJson(json['surveyStats'])
          : SurveyStats.empty(),
    );
  }

  static DashboardData empty() {
    return DashboardData(
      topMPTeamMember: null,
      topForumCategories: [],
      topIssueCategories: [],
      surveyStats: SurveyStats.empty(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'topMPTeamMember': topMPTeamMember,
      'topForumCategories': topForumCategories.map((f) => f.toJson()).toList(),
      'topIssueCategories': topIssueCategories.map((i) => i.toJson()).toList(),
      'surveyStats': surveyStats.toJson(),
    };
  }
}
class AnaForumCategory {
  final String? forumCategoryName;
  final String? forumName;
  final double conversationPercentage;

  AnaForumCategory({
    this.forumCategoryName,
    this.forumName,
    required this.conversationPercentage,
  });

  factory AnaForumCategory.fromJson(Map<String, dynamic> json) {
    return AnaForumCategory(
      forumCategoryName: json['forumCategoryName'],
      forumName: json['forumName'],
      conversationPercentage: json['conversationPercentage']?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'forumCategoryName': forumCategoryName,
      'forumName': forumName,
      'conversationPercentage': conversationPercentage,
    };
  }
}
class AnaIssueCategory {
  final int totalRaised;
  final String categoryId;
  final String categoryName;

  AnaIssueCategory({
    required this.totalRaised,
    required this.categoryId,
    required this.categoryName,
  });

  factory AnaIssueCategory.fromJson(Map<String, dynamic> json) {
    return AnaIssueCategory(
      totalRaised: json['totalRaised'] ?? 0,
      categoryId: json['categoryId'] ?? "",
      categoryName: json['categoryName'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalRaised': totalRaised,
      'categoryId': categoryId,
      'categoryName': categoryName,
    };
  }
}
class SurveyStats {
  final int totalConstituents;
  final double growthPercent;
  final int totalUsersParticipated;
  final double avgParticipationRate;

  SurveyStats({
    required this.totalConstituents,
    required this.growthPercent,
    required this.totalUsersParticipated,
    required this.avgParticipationRate,
  });

  factory SurveyStats.fromJson(Map<String, dynamic> json) {
    return SurveyStats(
      totalConstituents: json['totalConstituents'] ?? 0,
      growthPercent: json['growthPercent']?.toDouble() ?? 0.0,
      totalUsersParticipated: json['totalUsersParticipated'] ?? 0,
      avgParticipationRate: json['avgParticipationRate']?.toDouble() ?? 0.0,
    );
  }

  static SurveyStats empty() {
    return SurveyStats(
      totalConstituents: 0,
      growthPercent: 0.0,
      totalUsersParticipated: 0,
      avgParticipationRate: 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalConstituents': totalConstituents,
      'growthPercent': growthPercent,
      'totalUsersParticipated': totalUsersParticipated,
      'avgParticipationRate': avgParticipationRate,
    };
  }
}