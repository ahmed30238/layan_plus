// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_podcasts_retrieve_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPodcastRetrieveModel _$GetPodcastRetrieveModelFromJson(
  Map<String, dynamic> json,
) => GetPodcastRetrieveModel(
  id: json['id'] as String?,
  title: json['title'] == null
      ? null
      : Description.fromJson(json['title'] as Map<String, dynamic>),
  subtitle: json['subtitle'] == null
      ? null
      : Description.fromJson(json['subtitle'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : Description.fromJson(json['description'] as Map<String, dynamic>),
  coverImageUrl: json['cover_image_url'] as String?,
  squareCoverImageUrl: json['square_cover_image_url'] as String?,
  verticalCoverImageUrl: json['vertical_cover_image_url'] as String?,
  heroAccentColor: json['hero_accent_color'] as String?,
  isDemo: json['is_demo'] as bool?,
  isFree: json['is_free'] as bool?,
  isNew: json['is_new'] as bool?,
  isTrending: json['is_trending'] as bool?,
  publishStatus: $enumDecodeNullable(
    _$PublishStatusEnumMap,
    json['publish_status'],
  ),
  availableLanguages: (json['available_languages'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  episodes: (json['episodes'] as List<dynamic>?)
      ?.map((e) => Episode.fromJson(e as Map<String, dynamic>))
      .toList(),
  episodeCount: (json['episode_count'] as num?)?.toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$GetPodcastRetrieveModelToJson(
  GetPodcastRetrieveModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'cover_image_url': instance.coverImageUrl,
  'square_cover_image_url': instance.squareCoverImageUrl,
  'vertical_cover_image_url': instance.verticalCoverImageUrl,
  'hero_accent_color': instance.heroAccentColor,
  'is_demo': instance.isDemo,
  'is_free': instance.isFree,
  'is_new': instance.isNew,
  'is_trending': instance.isTrending,
  'publish_status': _$PublishStatusEnumMap[instance.publishStatus],
  'available_languages': instance.availableLanguages,
  'episodes': instance.episodes,
  'episode_count': instance.episodeCount,
  'created_at': instance.createdAt?.toIso8601String(),
};

const _$PublishStatusEnumMap = {PublishStatus.PUBLISHED: 'PUBLISHED'};

Episode _$EpisodeFromJson(Map<String, dynamic> json) => Episode(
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

Map<String, dynamic> _$EpisodeToJson(Episode instance) => <String, dynamic>{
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
