import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_list/get_stories_list_model.dart';

class StoriesListRepo {
  static Future<GetStoriesListModel> getStoriesList() async {
    final response = await NetworkCall().get(
      path: EndPoints.getStoriesList,
    );

    log('StoriesList response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetStoriesListModel.fromJson(data);
    log('StoriesList count: ${model.count}');
    return model;
  }
}