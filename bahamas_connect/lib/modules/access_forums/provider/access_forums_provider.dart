import 'package:bahamas_connect/core/services/repository/forum_repository.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/utils/utils.dart';
import '../models/forum_model.dart';

class AccessForumsProvider extends ChangeNotifier {
  bool isTextFieldStatus = false;
  final TextEditingController queryController = TextEditingController();
  void openTextField(bool value) {
    isTextFieldStatus = value;
    notifyListeners();
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool? isSelected;
  void changeEdit(bool value){
    isSelected = value;
    notifyListeners();
  }

  ForumModel? _filteredForumListModel;
  ForumModel? get filteredForumListModel => _filteredForumListModel;


  ForumModel? _forumModel;
  ForumModel? get forumModel => _forumModel;

  void filterForums(String query) {
    if (_forumModel == null) return;

    if (query.isEmpty) {
      _filteredForumListModel = _forumModel;
    } else {
      final allForums = _forumModel!.data.docs;

      final filteredList = allForums?.where((forum) {
        // final idMatch = forum.id.toLowerCase().contains(query.toLowerCase());
        final titleMatch = forum.name.toLowerCase().contains(query.toLowerCase());
        // final descMatch = forum..toLowerCase().contains(query.toLowerCase());

        return titleMatch;
      }).toList();

      _filteredForumListModel = ForumModel(
        status: _forumModel!.status,
        statusText: _forumModel!.statusText,
        message: _forumModel!.message,
        exeTime: _forumModel!.exeTime,
        data: ForumData(
          docs: filteredList,
          totalDocs: filteredList!.length,
          limit: _forumModel!.data.limit,
          page: _forumModel!.data.page,
          totalPages: _forumModel!.data.totalPages,
          pagingCounter: _forumModel!.data.pagingCounter,
          hasPrevPage: _forumModel!.data.hasPrevPage,
          hasNextPage: _forumModel!.data.hasNextPage,
          prevPage: _forumModel!.data.prevPage,
          nextPage: _forumModel!.data.nextPage,
        ),
      );
    }

    notifyListeners();
  }
  Future<void> fetchForum(BuildContext context) async {
  _isLoading = true;
  notifyListeners();

  final result = await ForumRepository().fetchForumList();


  if (result != null && result.status == 200) {

    _isLoading = false;

  _forumModel = result;
    _filteredForumListModel = result;
    notifyListeners();
  } else {
  // Handle error
  Utils.toastMessage("Failed to load forum list");
  }

  notifyListeners();
  }

}
