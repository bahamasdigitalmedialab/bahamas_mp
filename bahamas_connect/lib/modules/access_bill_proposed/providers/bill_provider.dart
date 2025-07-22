import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bahamas_connect/core/services/repository/billproposal_repository.dart';
import 'package:bahamas_connect/main.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import '../../../core/utils/utils.dart';
import '../models/bill_proposal_list_model.dart';
import '../models/proposal_detail_model.dart';

class BillProposalsProvider extends ChangeNotifier {
  TextEditingController controller = TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
  }

  String assignToId = "";
  bool _buttonLoading = false;
  bool get buttonLoading => _buttonLoading;
  setButtonLoading(bool value) {
    _buttonLoading = value;
    notifyListeners();
  }

  BillProposalModel? _proposalList;
  BillProposalModel? get proposalList => _proposalList;
  BillProposalModel? _filteredProposalList;
  BillProposalModel? get filteredProposalList => _filteredProposalList;
  BillProposalModel? _filteredIssueReport;
  BillProposalModel? get filteredIssueReport => _filteredIssueReport;
  BillProposalDetailModel? _proposalDetail;
  BillProposalDetailModel? get proposalDetail => _proposalDetail;

  Future<void> downloadAndSavePdf(String url) async {
    setButtonLoading(true);
    final response = await http.get(Uri.parse(url));
    final documentDirectory = await getApplicationDocumentsDirectory();
    final localPath = '${documentDirectory.path}/youth-plan.pdf';

    final file = File(localPath);
    await file.writeAsBytes(response.bodyBytes);
    if (response.statusCode == 200) {
      setButtonLoading(false);
      if (localPath.isNotEmpty) {
        Utils.actionSnackBar(
            "file Downloaded",
            SnackBarAction(
              label: "Open",
              onPressed: () {
                OpenFile.open(localPath); // Opens file using open_file package
              },
            ),
            navKey.currentContext!);
      } else {
        Utils.snackBar("File Not Downloaded", navKey.currentContext!);
      }
      notifyListeners();
    } else {
      Utils.toastMessage("Error Download File");
    }

    notifyListeners();
  }
  void searchProposal(String query) {
    final searchText = query.trim().toLowerCase();

    if (_proposalList == null) return;

    if (searchText.isEmpty) {
      _filteredProposalList = _proposalList; // Reset to full list
    } else {
      final filteredDocs = _proposalList!.data.docs.where((proposal) {
        final title = proposal.title.toLowerCase() ?? '';
        final id = proposal.titleId.toLowerCase() ?? '';
        final description = proposal.description.toLowerCase() ?? '';
        final status = proposal.status.toLowerCase() ?? '';

        return title.contains(searchText) || id.contains(searchText) || description.contains(searchText)|| status.contains(searchText);
      }).toList();
      _filteredProposalList = BillProposalModel(
        status: _proposalList!.status,
        statusText: _proposalList!.statusText,
        message: _proposalList!.message,
        exeTime: _proposalList!.exeTime,
        data: BillProposalData(
          docs: filteredDocs,
          totalDocs: filteredDocs.length ?? 0,
          limit: _proposalList!.data.limit,
          page: _proposalList!.data.page,
          totalPages: _proposalList!.data.totalPages,
          pagingCounter: _proposalList!.data.pagingCounter,
          hasPrevPage: _proposalList!.data.hasPrevPage,
          hasNextPage: _proposalList!.data.hasNextPage,
          prevPage: _proposalList!.data.prevPage,
          nextPage: _proposalList!.data.nextPage,
        ),
      );
    }

    notifyListeners();
  }

  Future<void> billProposalList() async {
    setLoading(true);
    final result = await ProposalRepo().proposalList();
    if (result != null && result.status == 200) {
      _proposalList = result;
      _filteredProposalList = _proposalList;
      setLoading(false);
      notifyListeners();
    } else {
      Utils.toastMessage("Failed to fetch Bill proposal List");
    }
    setLoading(false);
    notifyListeners();
  }

  Future<void> fetchProposalDetail(String id) async {
    setLoading(true);
    final result = await ProposalRepo().proposalDetail(id);
    if (result?.status == 200 && result?.statusText == "SUCCESS") {
      _proposalDetail = result;
      setLoading(false);
      notifyListeners();
    } else {
      Utils.toastMessage("Failed to fetch Bill proposal Detail");
      setLoading(false);
    }
    // setLoading(false);
    notifyListeners();
  }

  Future<int> changeProposalStatus(
      BuildContext context, String id, String stageName,
      [String? comment]) async {
    setButtonLoading(true);
    final result =
        await ProposalRepo().changeProposalStatus(id, stageName, comment);
    if (result?.statusCode == 200 &&
        jsonDecode(result!.body)['statusText'] == "SUCCESS") {
      setButtonLoading(false);
      Utils.greentoastMessage(jsonDecode(result.body)['statusText']);
      Navigator.pop(context);
      notifyListeners();
    } else {
      Utils.toastMessage("Failed to Change Proposal Status");
      setButtonLoading(false);
    }
    // setLoading(false);
    notifyListeners();
    return result!.statusCode;
  }

  Future<void> assignProposal(String proposalId, String memberId) async {
    setButtonLoading(true);
    final result = await ProposalRepo().assignProposal(proposalId, memberId);
    log("This is assign proposal Provideer result ==> ${result?.statusText}");
    if (result?.status == 200 && result?.statusText == "SUCCESS") {
      setButtonLoading(false);

      Utils.greentoastMessage("Successfully Assign the Proposal");

      // notifyListeners();
    } else {
      Utils.toastMessage("Failed to Assign Proposal");
      setButtonLoading(false);
    }
    // setLoading(false);
    notifyListeners();
  }
}
