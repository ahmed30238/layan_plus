// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_podcast_resume_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPodcastResumeModel _$GetPodcastResumeModelFromJson(
  Map<String, dynamic> json,
) => GetPodcastResumeModel(
  audioUrl: json['audio_url'] as String?,
  episodeId: json['episode_id'] as String?,
  podcastId: json['podcast_id'] as String?,
  title: json['title'] == null
      ? null
      : Title.fromJson(json['title'] as Map<String, dynamic>),
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
);

Map<String, dynamic> _$GetPodcastResumeModelToJson(
  GetPodcastResumeModel instance,
) => <String, dynamic>{
  'audio_url': instance.audioUrl,
  'episode_id': instance.episodeId,
  'podcast_id': instance.podcastId,
  'title': instance.title,
  'duration_seconds': instance.durationSeconds,
};

Title _$TitleFromJson(Map<String, dynamic> json) =>
    Title(ar: json['ar'] as String?);

Map<String, dynamic> _$TitleToJson(Title instance) => <String, dynamic>{
  'ar': instance.ar,
};
