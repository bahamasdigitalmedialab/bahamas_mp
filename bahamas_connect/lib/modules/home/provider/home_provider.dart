import 'dart:developer';

import 'package:bahamas_connect/core/services/repository/home_repository.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/utils.dart';
import '../model/homedata_model.dart';

class HomeProvider with ChangeNotifier {

   HomeDataModel? _homeData;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }
  HomeDataModel? get homeData => _homeData;
String dateSelected = "2025-05-20";

  Future<void> fetchHome(BuildContext context) async {
 setLoading(true);

    final result = await HomeRepository().fetchHomeData(dateSelected);


 log("fetch home data called && rsponse is ${result?.status}");
    if (result != null && result.status == 200) {
      _homeData = result;
      log("home Data loaded ==> ${_homeData.toString()}");
   setLoading(false);
   notifyListeners();
    } else {
      Utils.toastMessage("Failed to load home data");
    }
 setLoading(false);
    notifyListeners();
    // notifyListeners();
  }
}