// profile_provider.dart
import 'dart:developer';

import 'package:bahamas_connect/core/services/local/local_config.dart';
import 'package:bahamas_connect/modules/profile/profile_model.dart';
import 'package:flutter/material.dart';

import '../../core/services/network/networkapiServices.dart';
import '../../main.dart';


class ProfileProvider with ChangeNotifier {
  ProfileModel? _profile;

  ProfileModel? get profile => _profile;
  String? _mpId;

  String? get mpId => _mpId;

  Future<void> fetchProfile() async {
    final result = await NetworkApiService().fetchProfileData();
log("fetchprofile provider ==> $result");
    if (result != null && result.status) {
      _profile = result;
      sp?.putString(LocalConfig.mpId , result.data.id);
    log('This is Mp\'s id ${result.data.id}');

      notifyListeners();
    }
  }
}