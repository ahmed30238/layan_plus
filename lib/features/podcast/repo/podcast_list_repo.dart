import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_podcast_list_model.dart';

class PodcastListRepo {
  static Future<GetPodcastListModel> getPodcastList() async {
    final response = await NetworkCall().get(
      path: EndPoints.getPodcastList,
    );

    log('PodcastList response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetPodcastListModel.fromJson(data);
    log('PodcastList count: ${model.count}');
    return model;
  }
}