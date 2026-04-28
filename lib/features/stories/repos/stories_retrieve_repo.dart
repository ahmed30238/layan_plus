import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_retrieve/get_stories_retrieve_model.dart';

class StoriesRetrieveRepo {
  static Future<GetStoriesRetrieveModel> getStoriesRetrieve({
    required String storyId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getStoriesRetrieve(storyId: storyId),
    );

    log('StoriesRetrieve response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetStoriesRetrieveModel.fromJson(data);
    log('StoriesRetrieve id: ${model.id}');
    return model;
  }
}
