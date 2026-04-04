// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_story_read_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackStoryReadModel _$TrackStoryReadModelFromJson(Map<String, dynamic> json) =>
    TrackStoryReadModel(
      success: json['success'] as bool?,
      storiesReadThisMonth: (json['stories_read_this_month'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TrackStoryReadModelToJson(
  TrackStoryReadModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'stories_read_this_month': instance.storiesReadThisMonth,
};
