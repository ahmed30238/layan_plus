// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_podcast_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPodcastListModel _$GetPodcastListModelFromJson(Map<String, dynamic> json) =>
    GetPodcastListModel(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetPodcastListModelToJson(
  GetPodcastListModel instance,
) => <String, dynamic>{
  'count': instance.count,
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results,
};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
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
  publishStatus: json['publish_status'] as String?,
  availableLanguages: (json['available_languages'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  episodeCount: (json['episode_count'] as num?)?.toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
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
  'publish_status': instance.publishStatus,
  'available_languages': instance.availableLanguages,
  'episode_count': instance.episodeCount,
  'created_at': instance.createdAt?.toIso8601String(),
};
