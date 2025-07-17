import 'dart:developer';

import 'package:bahamas_connect/core/services/repository/forum_repository.dart';
import 'package:bahamas_connect/main.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/utils.dart';
import '../models/thread_list_model.dart';
import '../models/thread_with_comment_model.dart';

class ThreadProvider with ChangeNotifier {
  bool isTextFieldStatus = false;
  bool isEditingComment = false;
  void openTextField(bool value, {bool isEditing = false}) {
    isTextFieldStatus = value;
    isEditingComment = isEditing;
    notifyListeners();
  }

  ThreadListModel? _threadListModel;
  ThreadModel? _threadDetailModel;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  dynamic selectedThread;
  dynamic selectedThreadId;
  dynamic selectedCommentId;
  dynamic selectedThreadUserName;
  dynamic selectedThreadTitle;
  dynamic selectedThreadImage;
  ThreadListModel? _filteredThreadList;

  ThreadListModel? get filteredThreadList => _filteredThreadList;
  TextEditingController contentController = TextEditingController();
  // dynamic selectedThreadContent ;
  final TextEditingController commentController = TextEditingController();
  void clearController() {
    commentController.clear();
    notifyListeners();
  }

  ThreadModel? get threadDetailModel => _threadDetailModel;
  ThreadListModel? get threadListModel => _threadListModel;
  ThreadWithCommentModel? _threadWithCommentModel;
  ThreadWithCommentModel? get threadWithCommentModel => _threadWithCommentModel;
  void filterThreads(String query) {
    if (_threadListModel == null) return;
    log("$_threadListModel");
    if (query.isEmpty) {
      _filteredThreadList = _threadListModel; // Reset to full list
    } else {
      final allMembers = _threadListModel!.data.docs;

      final filteredList = allMembers
          ?.where((member) =>
              member.title.toLowerCase().contains(query.toLowerCase()))
          .toList();

      _filteredThreadList = ThreadListModel(
        status: _threadListModel!.status,
        statusText: _threadListModel!.statusText,
        message: _threadListModel!.message,
        exeTime: _threadListModel!.exeTime,
        data: ThreadListData(
          docs: filteredList,
          totalDocs: filteredList!.length,
          limit: _threadListModel!.data.limit,
          page: _threadListModel!.data.page,
          totalPages: _threadListModel!.data.totalPages,
          pagingCounter: _threadListModel!.data.pagingCounter,
          hasPrevPage: _threadListModel!.data.hasPrevPage,
          hasNextPage: _threadListModel!.data.hasNextPage,
        ),
      );
    }

    notifyListeners();
  }

  Future<void> fetchThreadList(String forumId) async {
    setLoading(true);

    final result = await ForumRepository().fetchThreadList(forumId);
    if (result != null && result.status == 200) {
      _threadListModel = result;
      setLoading(false);
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to load threads");
    }

    notifyListeners();
  }

  Future<void> fetchThreadDetail(String threadId) async {
    setLoading(true);
    final result = await ForumRepository().fetchThreadDetail(threadId);

    if (result != null && result.status == 200) {
      _threadDetailModel = result;
      setLoading(false);
    } else {
      setLoading(false);

      Utils.toastMessage("Failed to load threads");
    }

    notifyListeners();
  }

  Future<void> fetchThreadComments(String threadId) async {
    commentController.clear();
    setLoading(true);

    final result = await ForumRepository().fetchThreadWithComments(threadId);
    log("${result?.status} <== statusCode Thread Provider ");

    if (result != null && result.status == 200) {
      _threadWithCommentModel = result;
      setLoading(false);
    } else {
      Utils.toastMessage("Failed to load thread details");
      setLoading(false);
    }

    notifyListeners();
  }
  Future<void> createThread(dynamic data) async {
    setLoading(true);

    final result = await ForumRepository().createThread(data);
    log("Create Thread api result : ${result?.message} and ${result?.status}");

    if (result?.status &&  result?.message == "Your Thread has been added on Forum successfully") {
      Utils.greentoastMessage("Successfully Created Thread");
      setLoading(false);
      fetchThreadList(data['forum_id']);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    }
    else {
      Utils.toastMessage("Failed to Create Thread");
      setLoading(false);
    }
    notifyListeners();
  }
  Future<void> editThread(String threadId) async {
    setLoading(true);

    final content = contentController.text;
    final result = await ForumRepository()
        .editThread(threadId, selectedThreadTitle, content);

    if (result != null && result.status == 200) {
      setLoading(false);

      Utils.greentoastMessage("Successfully Saved Thread Details");

      Navigator.pop(navKey.currentContext!);
      // Navigator.pop(navKey.currentContext!);
    } else {
      setLoading(false);

      Utils.toastMessage("Failed to save thread details");
    }

    notifyListeners();
  }

  Future<void> deleteThread(String threadId) async {
    setLoading(true);

    final result = await ForumRepository().deleteThread(threadId);

    if (result != null && result.status == 200) {
      Utils.greentoastMessage("Successfully deleted Thread");
      setLoading(false);

      Navigator.pop(
        navKey.currentContext!,
        // navKey.currentContext!,
        // AppRoutes.dashboard,
        // (route) => false,
      );

// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.accessForums);
    } else {
      setLoading(false);
      Utils.toastMessage("Failed to deleted thread");
    }
    notifyListeners();
  }

  //Comments Section
  Future<void> commentOnthread(
    String threadId,
  ) async {
    setLoading(true);
    log("comment function called");
    final commentContent = commentController.text;
    notifyListeners();
    final result =
        await ForumRepository().commentOnThread(threadId, commentContent);

    if (result?.statusText == "SUCCESS" && result?.status == 201) {
      Utils.greentoastMessage("Successfully commented on Thread");
      fetchThreadComments(threadId);

      openTextField(false);
      setLoading(false);

// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    } else {
      Utils.toastMessage("${result?.statusText}");
      setLoading(false);
      // openTextField(false);
      // _isLoading = false;
      // notifyListeners();
    }
    // else {
    // Utils.toastMessage("Failed to commented on Thread");
    // _isLoading = false;
    // notifyListeners();
    // }
    notifyListeners();
  }

  Future<void> deleteComment(
    String commentId,
  ) async {
    setLoading(true);

    final result = await ForumRepository().deleteComment(commentId);

    if (result != null && result.status == 200) {
      Utils.greentoastMessage("Successfully deleted comment on Thread");
      fetchThreadComments(selectedThreadId);
      setLoading(false);
// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    } else {
      Utils.toastMessage("Failed to delete Comment");
      setLoading(false);
    }

    notifyListeners();
  }

  Future<void> editComment(String commentId, String threadId) async {
    setLoading(true);
    final content = commentController.text;
    final result =
        await ForumRepository().editComment(commentId, threadId, content);

    if (result != null && result.status == 200) {
      Utils.greentoastMessage("Successfully edited comment");
      setLoading(false);

      openTextField(false);
      commentController.clear();
      fetchThreadComments(selectedThreadId);
      notifyListeners();
// fetchThreadList(threadId);
//     Navigator.pushNamed(navKey.currentContext!, AppRoutes.commentListScreen);
    } else {
      Utils.toastMessage("Failed to Edit comment");
      setLoading(false);
    }

    notifyListeners();
  }
}
