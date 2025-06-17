import 'package:bahamas_connect/modules/terms_and_policies/term_model.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/services/repository/mpTeam_repository.dart';
import '../../../core/services/repository/term_repository.dart';
import '../../../core/utils/utils.dart';

class TermProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ContentModel? _termContent;
  ContentModel? get termContent => _termContent;
  setLoading(bool value){
    _isLoading = value;
  }
  Future<void> fetchContent(String slug) async {


    setLoading(true);
    notifyListeners();

    final result = await TermRepo().getContent(slug);


    if (result != null && result.status) {
      _termContent = result;
      setLoading(false);
      notifyListeners();
    }
    else {
      Utils.toastMessage("Failed to fetch content");
    }
    setLoading(false);
    notifyListeners();
  }


}