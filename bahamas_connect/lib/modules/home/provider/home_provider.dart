import 'dart:developer';

import 'package:bahamas_connect/core/services/repository/home_repository.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/utils.dart';
import '../model/homedata_model.dart';

class HomeProvider with ChangeNotifier {

   HomeDataModel? _homeData;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  HomeDataModel? get homeData => _homeData;
String dateSelected = "2025-05-20";

  Future<void> fetchHome(BuildContext context,) async {
    _isLoading = true;
    notifyListeners();

    final result = await HomeRepository().fetchHomeData(dateSelected);



    if (result != null && result.status == 200) {
      _isLoading = false;
      log("${result.data.todayEventList?.length}");
      _homeData = result;
      notifyListeners();
    } else {
      log("${result?.data.todayEventList?.length}");
      Utils.toastMessage("Failed to load home data");
    }

    notifyListeners();
  }
}