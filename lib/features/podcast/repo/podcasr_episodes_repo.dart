import 'dart:developer';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_podcast_episodes_model.dart';

class PodcastEpisodesRepo {
  static Future<List<GetPodcastEpisodesModel>> getPodcastEpisodes({
    required String podcastId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getPodcastEpisodes(podcastId: podcastId),
    );

    log('PodcastEpisodes response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) =>
              GetPodcastEpisodesModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    log('PodcastEpisodes count: ${model.length}');
    return model;
  }
}
