// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_audio_play_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackAudioPlayModel _$TrackAudioPlayModelFromJson(Map<String, dynamic> json) =>
    TrackAudioPlayModel(
      success: json['success'] as bool?,
      audioPlaysToday: (json['audio_plays_today'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TrackAudioPlayModelToJson(
  TrackAudioPlayModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'audio_plays_today': instance.audioPlaysToday,
};
