import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/track_audio_play_model.dart';

class TrackAudioPlayRepo {
  static Future<TrackAudioPlayModel> trackAudioPlay({
    required String episodeId,
    required String childId,
  }) async {
    final map = {"episode_id": episodeId, "child_id": childId};

    final response = await NetworkCall().post(
      path: EndPoints.trackAudioPlay,
      data: map,
    );

    log('TrackAudioPlay payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = TrackAudioPlayModel.fromJson(data);
    log('TrackAudioPlay audioPlaysToday: ${model.audioPlaysToday}');
    return model;
  }
}
