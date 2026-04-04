// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_podcast_latest_episode_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPodcastLatestEpisodeModel _$GetPodcastLatestEpisodeModelFromJson(
  Map<String, dynamic> json,
) => GetPodcastLatestEpisodeModel(
  id: json['id'] as String?,
  title: json['title'] == null
      ? null
      : Description.fromJson(json['title'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : Description.fromJson(json['description'] as Map<String, dynamic>),
  coverImageUrl: json['cover_image_url'] as String?,
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  podcast: json['podcast'] == null
      ? null
      : Podcast.fromJson(json['podcast'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetPodcastLatestEpisodeModelToJson(
  GetPodcastLatestEpisodeModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'cover_image_url': instance.coverImageUrl,
  'duration_seconds': instance.durationSeconds,
  'created_at': instance.createdAt?.toIso8601String(),
  'podcast': instance.podcast,
};

Podcast _$PodcastFromJson(Map<String, dynamic> json) => Podcast(
  id: json['id'] as String?,
  title: json['title'] == null
      ? null
      : Description.fromJson(json['title'] as Map<String, dynamic>),
  subtitle: json['subtitle'] == null
      ? null
      : Description.fromJson(json['subtitle'] as Map<String, dynamic>),
  coverImageUrl: json['cover_image_url'] as String?,
  squareCoverImageUrl: json['square_cover_image_url'] as String?,
  verticalCoverImageUrl: json['vertical_cover_image_url'] as String?,
  episodeCount: (json['episode_count'] as num?)?.toInt(),
  publishStatus: $enumDecodeNullable(
    _$PublishStatusEnumMap,
    json['publish_status'],
  ),
);

Map<String, dynamic> _$PodcastToJson(Podcast instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'cover_image_url': instance.coverImageUrl,
  'square_cover_image_url': instance.squareCoverImageUrl,
  'vertical_cover_image_url': instance.verticalCoverImageUrl,
  'episode_count': instance.episodeCount,
  'publish_status': _$PublishStatusEnumMap[instance.publishStatus],
};

const _$PublishStatusEnumMap = {PublishStatus.PUBLISHED: 'PUBLISHED'};
