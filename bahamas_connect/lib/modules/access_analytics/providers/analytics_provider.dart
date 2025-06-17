import 'dart:developer';

import 'package:flutter/cupertino.dart';

import '../../../core/services/repository/analytics_repository.dart';
import '../../../core/utils/utils.dart';
import '../models/analytics_model.dart';
import '../models/metrics_model.dart';

class AnalyticsProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
  }
  DashboardAnalyticsModel? _dashboardAnalytics;
  DashboardAnalyticsModel? get dashboardAnalytics => _dashboardAnalytics;
  PerformanceMetricsModel? _dashboardMetrics;
  PerformanceMetricsModel? get dashboardMetrics => _dashboardMetrics;

  Future<void> fetchAnalytics() async {

    setLoading(true);

final result = await AnalyticsRepo().fetchAnalytics();

    if (result != null && result.status == 200) {
      _dashboardAnalytics = result;
      log("this is analytics result ==> ${result.data}");
      setLoading(false);
      notifyListeners();
    }
    else {
      Utils.toastMessage("Failed to fetch analytics Report");
    }
    setLoading(false);
    notifyListeners();
  }
  Future<void> fetchMetrics() async {

    setLoading(true);

final result = await AnalyticsRepo().fetchMetrics();

    if (result != null && result.status == 200) {
      _dashboardMetrics = result;
      log("this is analytics result ==> ${result.data}");
      setLoading(false);
      notifyListeners();
    }
    else {
      Utils.toastMessage("Failed to fetch analytics Metrics");
    }
    setLoading(false);
    notifyListeners();
  }

}