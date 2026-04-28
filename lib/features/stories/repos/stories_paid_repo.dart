import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_paid/get_stories_paid_model.dart';

class StoriesPaidRepo {
  static Future<List<GetStoriesPaidModel>> getStoriesPaid() async {
    final response = await NetworkCall().get(path: EndPoints.getStoriesPaid);

    log('StoriesPaid response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) => GetStoriesPaidModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    log('StoriesPaid count: ${model.length}');
    return model;
  }
}
