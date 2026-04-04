import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_podcast_latest_episode_model.dart';

class PodcastLatestEpisodeRepo {
  static Future<List<GetPodcastLatestEpisodeModel>>
  getPodcastLatestEpisode() async {
    final response = await NetworkCall().get(
      path: EndPoints.getPodcastLatestEpisode,
    );

    log('PodcastLatestEpisode response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) => GetPodcastLatestEpisodeModel.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();

    log('PodcastLatestEpisode count: ${model.length}');
    return model;
  }
}
