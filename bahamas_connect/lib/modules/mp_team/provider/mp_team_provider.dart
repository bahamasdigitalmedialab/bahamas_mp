import 'dart:developer';

import 'package:bahamas_connect/core/services/repository/mpTeam_repository.dart';

import '../../../core/services/network/networkapiServices.dart';
import '../../../core/utils/utils.dart';
import '../mp_time_list_model.dart';
import 'package:flutter/material.dart';

import 'mp_team_add_edit_model.dart';
class MpTeamProvider with ChangeNotifier {
  final filterKeyController = TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController roleController = TextEditingController();

  MpTeamListModel? _mpTeamList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String selectedRole = '';
  // setSelectedRole(String value){
  //   log(selectedRole);
  //   selectedRole = value;
  // }

  MpTeamListModel? _filteredMpTeamList;
  MpTeamListModel? get mpTeamList => _mpTeamList;

  bool isDeleted  = false;
  MpTeamListModel? get filteredMpTeamList => _filteredMpTeamList;
  final MpteamRepo authRepo = MpteamRepo();
setIsDeleted(bool value){
  isDeleted = value;
}
  Future<void> fetchMpTeam() async {
    if (_isLoading) return;

    _isLoading = true;
    notifyListeners();

    final result = await MpteamRepo().fetchMpTeamList();

    _isLoading = false;

    if (result != null && result.status == 200) {
      _mpTeamList = result;
      _filteredMpTeamList = result;
    } else {
      Utils.toastMessage("Failed to load MP team");
    }

    notifyListeners();
  }
  // Future<void> fetchMpTeam() async {
  //   if (_isLoading) return;
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   final result = await NetworkApiService().fetchMpTeamList();
  //
  //   _isLoading = false;
  //
  //   if (result != null && result.status == 200) {
  //     _mpTeamList = result;
  //     _filteredMpTeamList = result;
  //   } else {
  //     Utils.toastMessage("Failed to load MP team");
  //   }
  //
  //   notifyListeners();
  // }
  void filterMembers(String query) {
    if (_mpTeamList == null) return;
log("$_mpTeamList");
    if (query.isEmpty) {
      _filteredMpTeamList = _mpTeamList; // Reset to full list
    } else {
      final allMembers = _mpTeamList!.data.docs;

      final filteredList = allMembers
          .where((member) =>
      member.name.toLowerCase().contains(query.toLowerCase()) ||
          member.email.toLowerCase().contains(query.toLowerCase()) ||member.email.toLowerCase().contains(query.toLowerCase())
      )
          .toList();

      _filteredMpTeamList = MpTeamListModel(
        status: _mpTeamList!.status,
        statusText: _mpTeamList!.statusText,
        message: _mpTeamList!.message,
        exeTime: _mpTeamList!.exeTime,
        data: MpTeamData(
          docs: filteredList,
          totalDocs: filteredList.length,
          limit: _mpTeamList!.data.limit,
          page: _mpTeamList!.data.page,
          totalPages: _mpTeamList!.data.totalPages,
          pagingCounter: _mpTeamList!.data.pagingCounter,
          hasPrevPage: _mpTeamList!.data.hasPrevPage,
          hasNextPage: _mpTeamList!.data.hasNextPage,
        ),
      );
    }

    notifyListeners();
  }
  Future<void> deleteTeamMember(String memberId) async {
    // if (_isLoading) return;
    //
    // _isLoading = true;
    // notifyListeners();

    final result = await MpteamRepo().deleteMpTeamMember(memberId);

    _isLoading = false;

    if (result?.status == 200 && result?.statusText == "Mp Team Deleted successfully") {
      fetchMpTeam();
setIsDeleted(true);
notifyListeners();
      Utils.toastMessage("Member Successfully Deleted");

    } else {
      Utils.toastMessage("Failed to Delete Member");
    }

    notifyListeners();
  }

  //Team Member Status Active - Deactivate
  Future<void> memberStatusChange(String memberId) async {
    // if (_isLoading) return;
    //
    // _isLoading = true;
    // notifyListeners();

    final result = await MpteamRepo().memberStatusChange(memberId);

    _isLoading = false;

    if (result?.status == 200 && result?.statusText == "SUCCESS") {
      fetchMpTeam();
      Utils.toastMessage("Member Status Successfully Changed");
    } else {
      Utils.toastMessage("Failed to Change Status");
    }

    notifyListeners();
  }
  //Add or Edit Mp Team Member
  Future<void> addOrEditMember(MpTeamAddEditModel model) async {
    final apiService = NetworkApiService();

    final result = await MpteamRepo().addEditMpTeamMember(model);

    if (result != null) {
      Utils.toastMessage(result.statusText );

      // Optionally refresh list
      fetchMpTeam();
    } else {
      Utils.toastMessage(result?.statusText ?? "Failed to save member");
    }
  }
}