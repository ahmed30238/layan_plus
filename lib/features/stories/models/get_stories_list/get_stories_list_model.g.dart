// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_stories_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStoriesListModel _$GetStoriesListModelFromJson(Map<String, dynamic> json) =>
    GetStoriesListModel(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetStoriesListModelToJson(
  GetStoriesListModel instance,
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
  imageUrl: json['image_url'] as String?,
  heroCoverImageUrl: json['hero_cover_image_url'] as String?,
  heroCoverPortraitUrl: json['hero_cover_portrait_url'] as String?,
  heroCoverTabletUrl: json['hero_cover_tablet_url'] as String?,
  heroCoverSquareUrl: json['hero_cover_square_url'] as String?,
  detailCoverImageUrl: json['detail_cover_image_url'] as String?,
  type: $enumDecodeNullable(_$TypeEnumMap, json['type']),
  category: json['category'],
  linkedAdventureId: (json['linked_adventure_id'] as num?)?.toInt(),
  isFree: json['is_free'] as bool?,
  isNew: json['is_new'] as bool?,
  isDemo: json['is_demo'] as bool?,
  publishStatus: $enumDecodeNullable(
    _$PublishStatusEnumMap,
    json['publish_status'],
  ),
  creationStatus: $enumDecodeNullable(
    _$CreationStatusEnumMap,
    json['creation_status'],
  ),
  isCompleted: json['is_completed'] as bool?,
  publishAt: json['publish_at'] == null
      ? null
      : DateTime.parse(json['publish_at'] as String),
  points: (json['points'] as num?)?.toInt(),
  pageCount: (json['page_count'] as num?)?.toInt(),
  totalPages: (json['total_pages'] as num?)?.toInt(),
  learningGoals: json['learning_goals'] as List<dynamic>?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'image_url': instance.imageUrl,
  'hero_cover_image_url': instance.heroCoverImageUrl,
  'hero_cover_portrait_url': instance.heroCoverPortraitUrl,
  'hero_cover_tablet_url': instance.heroCoverTabletUrl,
  'hero_cover_square_url': instance.heroCoverSquareUrl,
  'detail_cover_image_url': instance.detailCoverImageUrl,
  'type': _$TypeEnumMap[instance.type],
  'category': instance.category,
  'linked_adventure_id': instance.linkedAdventureId,
  'is_free': instance.isFree,
  'is_new': instance.isNew,
  'is_demo': instance.isDemo,
  'publish_status': _$PublishStatusEnumMap[instance.publishStatus],
  'creation_status': _$CreationStatusEnumMap[instance.creationStatus],
  'is_completed': instance.isCompleted,
  'publish_at': instance.publishAt?.toIso8601String(),
  'points': instance.points,
  'page_count': instance.pageCount,
  'total_pages': instance.totalPages,
  'learning_goals': instance.learningGoals,
  'created_at': instance.createdAt?.toIso8601String(),
};

const _$TypeEnumMap = {Type.AUDIO: 'audio'};

const _$PublishStatusEnumMap = {
  PublishStatus.COMING_SOON: 'COMING_SOON',
  PublishStatus.PUBLISHED: 'PUBLISHED',
};

const _$CreationStatusEnumMap = {
  CreationStatus.REVIEWED: 'reviewed',
  CreationStatus.UPLOADED: 'uploaded',
};
