// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_podcast_episodes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPodcastEpisodesModel _$GetPodcastEpisodesModelFromJson(
  Map<String, dynamic> json,
) => GetPodcastEpisodesModel(
  id: json['id'] as String?,
  title: json['title'] == null
      ? null
      : Description.fromJson(json['title'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : Description.fromJson(json['description'] as Map<String, dynamic>),
  coverImageUrl: json['cover_image_url'] as String?,
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  order: (json['order'] as num?)?.toInt(),
  publishStatus: $enumDecodeNullable(
    _$PublishStatusEnumMap,
    json['publish_status'],
  ),
  publishAt: json['publish_at'],
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$GetPodcastEpisodesModelToJson(
  GetPodcastEpisodesModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'cover_image_url': instance.coverImageUrl,
  'duration_seconds': instance.durationSeconds,
  'order': instance.order,
  'publish_status': _$PublishStatusEnumMap[instance.publishStatus],
  'publish_at': instance.publishAt,
  'created_at': instance.createdAt?.toIso8601String(),
};

const _$PublishStatusEnumMap = {PublishStatus.PUBLISHED: 'PUBLISHED'};
