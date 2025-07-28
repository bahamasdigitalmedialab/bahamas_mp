import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/components/customSnackBar.dart';
import 'package:bahamas_connect/core/routes/routes.dart';
import 'package:bahamas_connect/core/services/repository/mpTeam_repository.dart';
import 'package:bahamas_connect/main.dart';
import 'package:path/path.dart';

import '../../../core/services/local/local_config.dart';
import '../../../core/services/network/networkapiServices.dart';
import '../../../core/utils/utils.dart';
import '../mp_team_list_model.dart';
import 'package:flutter/material.dart';

import 'mp_team_add_edit_model.dart';

class MpTeamProvider with ChangeNotifier {
  final filterKeyController = TextEditingController();
  final List<String> memberRole = [
    'Forum Manager',
    'Issue Manager',
    'Bill Manager',
    'Message Access',
    'Manage Events & Projects',
    'Manage Polls & Surveys',
    'Manage Policy Change',
    'Manage Notifications',
    'Access Analytics'
  ];
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  MultiSelectController<String> roleMultiSelectController =
      MultiSelectController([]);

  emptyController() {
    log("Clear Controller Called");
    nameController.text = "";
    roleController.text = "";
    emailController.text = '';
    notifyListeners();
  }

  clearController() {
    log("Clear Controller Called");
    nameController.clear();

    roleController.clear();

    emailController.clear();

    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  setSelectedValue(dynamic value) {
    selectedMultiRole = roleMultiSelectController.value;
    notifyListeners();
  }

  String assignToId = '';
  String selectedRole = '';
  List<String> selectedMultiRole = [];

  bool isDeleted = false;

  MpTeamListModel? _mpTeamList;
  MpTeamListModel? get mpTeamList => _mpTeamList;
  List<MpTeam> _filteredByRole = [];
  List<MpTeam> get filteredByRole => _filteredByRole;
  List<MpTeam> _teamMemberList = [];
  List<MpTeam> get teamMemberList => _teamMemberList;
  MpTeamListModel? _filteredMpTeamList;
  MpTeamListModel? get filteredMpTeamList => _filteredMpTeamList;

  final MpteamRepo authRepo = MpteamRepo();
  setIsDeleted(bool value) {
    isDeleted = value;
  }

  Future<void> fetchMpTeam() async {
    
    if (_isLoading) return;
    setLoading(true);
    dynamic roles = sp?.getStringList(LocalConfig.roles);

  final result = await MpteamRepo().fetchMpTeamList();

  if (result != null && result.status == 200) {
    _mpTeamList = result;
    _filteredMpTeamList = result;
    setLoading(false);
    notifyListeners();
  } else {
    Utils.toastMessage(
        result?.message ?? "Failed to load MP team list");
    // Utils.toastMessage("Failed to load MP team");
    setLoading(false);
  }



    notifyListeners();
  }

  void memberList() {
    log("this is member list Function");
    _teamMemberList =
        _mpTeamList!.data.docs.where((member) => member.isActive).toList();
    log("this is first member name ==> ${_teamMemberList[0].name}");
    notifyListeners();
  }

  void filterByRole() {
    _filteredByRole = _mpTeamList!.data.docs
        .where((member) =>
            member.roles.contains("Issue Manager") && member.isActive)
        .toList();
    log(_filteredByRole[0].name);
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
              member.roles
                  .toList()
                  .where(
                    (element) =>
                        element.toLowerCase().contains(query.toLowerCase()),
                  )
                  .toList()
                  .isNotEmpty ||
              member.name.toLowerCase().contains(query.toLowerCase()) ||
              member.roles.toList().contains(query.toLowerCase()) ||
              member.email.toLowerCase().contains(query.toLowerCase()) ||
              member.email.toLowerCase().contains(query.toLowerCase()))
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

    if (result?.status == 200 && result?.statusText == "SUCCESS") {
      fetchMpTeam();
      setIsDeleted(true);
      notifyListeners();
      Utils.greentoastMessage("Member Successfully Deleted");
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
      CustomSnackbar.greenShowSnackBar(
          '', "Member Status Successfully Changed");
      // Utils.toastMessage();
    } else {
      Utils.toastMessage("Failed to Change Status");
    }

    notifyListeners();
  }

  //Add or Edit Mp Team Member
  Future<void> addTeamMember(MpTeamAddEditModel model) async {
    final apiService = NetworkApiService();
    setLoading(true);

    final result = await MpteamRepo().addMpTeamMember(model);

    if (result != null && result.statusText == "SUCCESS") {
      // CustomSnackbar.greenShowSnackBar('', result.statusText);

      // Utils.toastMessage(result.statusText );
      nameController = TextEditingController();
      roleController = TextEditingController();
      emailController = TextEditingController();

      // Optionally refresh list

      notifyListeners();
      setLoading(false);
      await fetchMpTeam().then(
        (value) => Navigator.pop(navKey.currentContext!),
      );
    } else {
      setLoading(false);
    }
    notifyListeners();
  }

  Future<void> editTeamMember(MpTeamAddEditModel model, memberId) async {
    setLoading(true);
    final apiService = NetworkApiService();

    final result = await MpteamRepo().editMpTeamMember(model, memberId);

    if (result != null && result.statusText == "SUCCESS") {
      Utils.greentoastMessage("Successfully Updated Team Member");
      // CustomSnackbar.greenShowSnackBar('', "Member Status Successfully Changed");

      // Utils.toastMessage(result.statusText );
      // _isLoading = false;
      // notifyListeners();
      setLoading(false);
      Navigator.pop(navKey.currentContext!);
// Navigator.pop(navKey.currentContext!);
      // Optionally refresh list
      fetchMpTeam();
    } else {
      Utils.toastMessage(result?.statusText ?? "Failed to save member");
      setLoading(false);
    }
    notifyListeners();
  }
}
