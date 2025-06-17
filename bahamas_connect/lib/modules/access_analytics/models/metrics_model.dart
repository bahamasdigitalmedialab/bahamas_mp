class PerformanceMetricsModel {
  final int status;
  final String statusText;
  final String message;
  final PerformanceData data;
  final int exeTime;

  PerformanceMetricsModel({
    required this.status,
    required this.statusText,
    required this.message,
    required this.data,
    required this.exeTime,
  });

  factory PerformanceMetricsModel.fromJson(Map<String, dynamic> json) {
    var categoryList = json['data']['categoryWiseDistribution'] as List?;
    List<CategoryDistribution> categories = categoryList
        ?.map((item) => CategoryDistribution.fromJson(item))
        .toList() ??
        [];

    var monthlyList = json['data']['monthlyRaisedVsResolved'] as List?;
    List<MonthlyMetric> monthlyMetrics = monthlyList
        ?.map((item) => MonthlyMetric.fromJson(item))
        .toList() ??
        [];

    return PerformanceMetricsModel(
      status: json['status'],
      statusText: json['statusText'],
      message: json['message'],
      data: PerformanceData.fromJson(
        json['data'],
        categories,
        monthlyMetrics,
      ),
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
class PerformanceData {
  final int totalProblemsReported;
  final double resolutionRate;
  final double? averageClosingTimeInDays;
  final double? longestTimeToCloseInDays;
  final List<CategoryDistribution> categoryWiseDistribution;
  final List<MonthlyMetric> monthlyRaisedVsResolved;

  PerformanceData({
    required this.totalProblemsReported,
    required this.resolutionRate,
    this.averageClosingTimeInDays,
    this.longestTimeToCloseInDays,
    required this.categoryWiseDistribution,
    required this.monthlyRaisedVsResolved,
  });

  factory PerformanceData.fromJson(Map<String, dynamic> json,
      List<CategoryDistribution> categories,
      List<MonthlyMetric> monthlyMetrics) {
    return PerformanceData(
      totalProblemsReported: json['totalProblemsReported'] ?? 0,
      resolutionRate: json['resolutionRate']?.toDouble() ?? 0.0,
      averageClosingTimeInDays: json['averageClosingTimeInDays']?.toDouble(),
      longestTimeToCloseInDays: json['longestTimeToCloseInDays']?.toDouble(),
      categoryWiseDistribution: categories,
      monthlyRaisedVsResolved: monthlyMetrics,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalProblemsReported': totalProblemsReported,
      'resolutionRate': resolutionRate,
      'averageClosingTimeInDays': averageClosingTimeInDays,
      'longestTimeToCloseInDays': longestTimeToCloseInDays,
      'categoryWiseDistribution':
      categoryWiseDistribution.map((c) => c.toJson()).toList(),
      'monthlyRaisedVsResolved':
      monthlyRaisedVsResolved.map((m) => m.toJson()).toList(),
    };
  }
}
class CategoryDistribution {
  final String title;
  final int count;

  CategoryDistribution({required this.title, required this.count});

  factory CategoryDistribution.fromJson(Map<String, dynamic> json) {
    return CategoryDistribution(
      title: json['title'] ?? "",
      count: json['count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'count': count,
    };
  }
}
class MonthlyMetric {
  final String month;
  final int raised;
  final int resolved;

  MonthlyMetric({
    required this.month,
    required this.raised,
    required this.resolved,
  });

  factory MonthlyMetric.fromJson(Map<String, dynamic> json) {
    return MonthlyMetric(
      month: json['month'] ?? "",
      raised: json['raised'] ?? 0,
      resolved: json['resolved'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'month': month,
      'raised': raised,
      'resolved': resolved,
    };
  }
}