import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_podcasts_retrieve_model.dart';

class PodcastRetrieveRepo {
  static Future<GetPodcastRetrieveModel> getPodcastRetrieve({
    required String podcastId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getPodcastRetrieve(podcastId: podcastId),
    );

    log('PodcastRetrieve response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetPodcastRetrieveModel.fromJson(data);
    log('PodcastRetrieve id: ${model.id}');
    return model;
  }
}
