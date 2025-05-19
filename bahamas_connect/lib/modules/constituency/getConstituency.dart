
import 'package:bahamas_connect/core/services/network/networkapiServices.dart';

import '../../main.dart';
import '../../models/constituency_model.dart';
import '../../core/utils/api_constants.dart';
import '../../core/services/local/local_config.dart';

Future<ConstituencyModel?> fetchConstituencyList() async {
  final headers = {
    "Content-Type": "application/json",
    "Authorization": "Bearer ${sp?.getString(LocalConfig.token)?.trim()}",
  };
  final apiServices = NetworkApiService();
  final url = BhamasaApiConstant.constituencyListApi;

  try {
    final response = await apiServices.getGetApiResponse(url, headers);
    if (response != null && response.status) {
      return ConstituencyModel.fromJson(response.body);
    } else {
      print("Failed to load constituencies");
      return null;
    }
  } catch (e) {
    print("Error fetching constituency list: $e");
    return null;
  }
}