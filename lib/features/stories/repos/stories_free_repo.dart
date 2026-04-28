import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_free/get_stories_free_model.dart';

class StoriesFreeRepo {
  static Future<List<GetStoriesFreeModel>> getStoriesFree() async {
    final response = await NetworkCall().get(path: EndPoints.getStoriesFree);

    log('StoriesFree response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) => GetStoriesFreeModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    log('StoriesFree count: ${model.length}');
    return model;
  }
}
