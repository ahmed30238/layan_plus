import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/track_story_read_model.dart';

class TrackStoryReadRepo {
  static Future<TrackStoryReadModel> trackStoryRead({
    required String storyId,
    required String childId,
  }) async {
    final map = {"story_id": storyId, "child_id": childId};

    final response = await NetworkCall().post(
      path: EndPoints.trackStoryRead,
      data: map,
    );

    log('TrackStoryRead payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = TrackStoryReadModel.fromJson(data);
    log('TrackStoryRead storiesReadThisMonth: ${model.storiesReadThisMonth}');
    return model;
  }
}
