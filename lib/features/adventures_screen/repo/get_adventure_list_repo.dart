import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../adventures_models/get_adventures_list_model.dart';

class AdventuresListRepo {
  static Future<GetAdventuresListModel> getAdventuresList() async {
    final response = await NetworkCall().get(
      path: EndPoints.getAdventureList,
    );

    log('AdventuresList response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetAdventuresListModel.fromJson(data);
    log('AdventuresList count: ${model.count}');
    return model;
  }
}