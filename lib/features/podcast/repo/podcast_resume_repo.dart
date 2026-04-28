import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_podcast_resume_model.dart';

class PodcastResumeRepo {
  static Future<GetPodcastResumeModel> getPodcastResume({
    required String podcastId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getPodcastResume(podcastId: podcastId),
    );

    log('PodcastResume response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetPodcastResumeModel.fromJson(data);
    log('PodcastResume episodeId: ${model.episodeId}');
    return model;
  }
}
