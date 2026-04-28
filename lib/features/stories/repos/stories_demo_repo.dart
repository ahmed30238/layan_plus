import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_demo/get_stories_demo_model.dart';

class StoriesDemoRepo {
  static Future<List<GetStoriesDemoModel>> getStoriesDemo() async {
    final response = await NetworkCall().get(path: EndPoints.getStoriesDemo);

    log('StoriesDemo response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) => GetStoriesDemoModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    log('StoriesDemo count: ${model.length}');
    return model;
  }
}
