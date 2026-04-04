import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_podcast_episode_player_model.dart';

class PodcastEpisodePlayerRepo {
  static Future<GetPodcastEpisodePlayerModel> getPodcastEpisodePlayer({
    required String episodeId,
    required String podcastId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getPodcastEpisodePlayer(
        episodeId: episodeId,
        podcastId: podcastId,
      ),
    );

    log('PodcastEpisodePlayer response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetPodcastEpisodePlayerModel.fromJson(data);
    log('PodcastEpisodePlayer episodeId: ${model.episodeId}');
    return model;
  }
}
