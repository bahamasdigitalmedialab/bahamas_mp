import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';

import '../../../core/utils/utils.dart';
import '../../../models/constituency_model.dart';

import 'package:flutter/material.dart';

import '../getConstituency.dart';

class ConstituencyProvider with ChangeNotifier {
  List<Constituency> _constituencies = [];
  bool isLoading = false;
  bool isConSelected = false;
  setConSelected(bool value) {
    isConSelected = value;
  }

  final SingleSelectController<String> constitencyController =
      SingleSelectController("");
// TextEditingController constitencyController = TextEditingController();
  void setLoading(bool status) {
    isLoading = status;
    notifyListeners();
  }
  // String? _selectedConstituency;
  // bool _isConSelected = false;

  // String? get selectedConstituency => _selectedConstituency;
  // bool get isConSelected => _isConSelected;

  // void setSelectedConstituency(String name, String id) {
  //   _selectedConstituency = name;
  //   _isConSelected = true;
  //   notifyListeners();
  // }
  void setSelectedConstituency(String value) {
    log("this is Select Constituency ==> $value");
    constitencyController.value = value;
    // _isConSelected = value;
    notifyListeners();
  }

  clearConstituency() {
    constitencyController.value = '';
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
