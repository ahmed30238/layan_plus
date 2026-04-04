// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_podcast_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostPodcastProgressModel _$PostPodcastProgressModelFromJson(
  Map<String, dynamic> json,
) => PostPodcastProgressModel(
  id: json['id'] as String?,
  episodeId: json['episode_id'] as String?,
  episodeTitle: json['episode_title'] as String?,
  currentTime: (json['current_time'] as num?)?.toInt(),
  completed: json['completed'] as bool?,
  startedAt: json['started_at'] == null
      ? null
      : DateTime.parse(json['started_at'] as String),
  lastUpdated: json['last_updated'] == null
      ? null
      : DateTime.parse(json['last_updated'] as String),
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
);

Map<String, dynamic> _$PostPodcastProgressModelToJson(
  PostPodcastProgressModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'episode_id': instance.episodeId,
  'episode_title': instance.episodeTitle,
  'current_time': instance.currentTime,
  'completed': instance.completed,
  'started_at': instance.startedAt?.toIso8601String(),
  'last_updated': instance.lastUpdated?.toIso8601String(),
  'completed_at': instance.completedAt?.toIso8601String(),
};
