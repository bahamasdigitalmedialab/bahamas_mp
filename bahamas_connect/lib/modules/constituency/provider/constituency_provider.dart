
import 'dart:developer';

import '../../../core/utils/utils.dart';
import '../../../models/constituency_model.dart';

import 'package:flutter/material.dart';

import '../getConstituency.dart';
class ConstituencyProvider with ChangeNotifier {
  List<Constituency> _constituencies = [];
  bool isLoading = false;

  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }

  List<Constituency> get constituencies => _constituencies;
  List<String> get constituencyNames {
    return _constituencies.map((constituency) => constituency.name).toList();
  }

  Future<void> fetchConstituencies(BuildContext context) async {
    setLoading(true);
    notifyListeners();


    final result = await fetchConstituencyList();

    if (result != null && result.status) {
      _constituencies = result.data;
      log("this is constituecies list length ${_constituencies.length.toString()}");
    } else {
      // Show error or navigate back
      Utils.toastMessage(result?.message ?? "Failed to load data");
    }

    setLoading(false);
    notifyListeners();
  }
}