// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_adventures_retrieve_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAdventuresRetrieveModel _$GetAdventuresRetrieveModelFromJson(
  Map<String, dynamic> json,
) => GetAdventuresRetrieveModel(
  id: (json['id'] as num?)?.toInt(),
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
  storyCount: (json['story_count'] as num?)?.toInt(),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  status: json['status'] as String?,
  isNew: json['is_new'] as bool?,
  isTrending: json['is_trending'] as bool?,
  featured: json['featured'] as bool?,
  progress: (json['progress'] as num?)?.toInt(),
  completed: json['completed'] as bool?,
);

Map<String, dynamic> _$GetAdventuresRetrieveModelToJson(
  GetAdventuresRetrieveModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'image_url': instance.imageUrl,
  'story_count': instance.storyCount,
  'created_at': instance.createdAt?.toIso8601String(),
  'status': instance.status,
  'is_new': instance.isNew,
  'is_trending': instance.isTrending,
  'featured': instance.featured,
  'progress': instance.progress,
  'completed': instance.completed,
};
