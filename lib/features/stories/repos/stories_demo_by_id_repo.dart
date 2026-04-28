import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_demo_by_id_model/get_stories_demo_by_id_model.dart';

class StoriesDemoByIdRepo {
  static Future<GetStoriesDemoByIdModel> getStoriesDemoById({
    required int storyDemoId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getStoriesDemoById(storyDemoId: storyDemoId),
    );

    log('StoriesDemoById response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetStoriesDemoByIdModel.fromJson(data);
    log('StoriesDemoById id: ${model.id}');
    return model;
  }
}
