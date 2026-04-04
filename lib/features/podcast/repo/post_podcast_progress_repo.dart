import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/post_podcast_progress_model.dart';

class PostPodcastProgressRepo {
  static Future<PostPodcastProgressModel> postPodcastProgress({
    required String episodeId,
    required int currentTime,
    required bool completed,
  }) async {
    final map = {
      "current_time": currentTime,
      "completed": completed,
    };

    final response = await NetworkCall().post(
      path: EndPoints.postPodcastProgress(episodeId: episodeId),
      data: map,
    );

    log('PostPodcastProgress payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = PostPodcastProgressModel.fromJson(data);
    log('PostPodcastProgress id: ${model.id}');
    return model;
  }
}