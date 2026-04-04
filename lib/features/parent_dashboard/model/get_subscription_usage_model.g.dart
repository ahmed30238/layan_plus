// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_subscription_usage_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSubscriptionUsageModel _$GetSubscriptionUsageModelFromJson(
  Map<String, dynamic> json,
) => GetSubscriptionUsageModel(
  childrenCount: (json['children_count'] as num?)?.toInt(),
  storiesReadThisMonth: (json['stories_read_this_month'] as num?)?.toInt(),
  audioPlaysToday: (json['audio_plays_today'] as num?)?.toInt(),
  limits: json['limits'] == null
      ? null
      : Limits.fromJson(json['limits'] as Map<String, dynamic>),
  canAddChild: json['can_add_child'] as bool?,
  canReadStory: json['can_read_story'] as bool?,
  canPlayAudio: json['can_play_audio'] as bool?,
);

Map<String, dynamic> _$GetSubscriptionUsageModelToJson(
  GetSubscriptionUsageModel instance,
) => <String, dynamic>{
  'children_count': instance.childrenCount,
  'stories_read_this_month': instance.storiesReadThisMonth,
  'audio_plays_today': instance.audioPlaysToday,
  'limits': instance.limits,
  'can_add_child': instance.canAddChild,
  'can_read_story': instance.canReadStory,
  'can_play_audio': instance.canPlayAudio,
};

Limits _$LimitsFromJson(Map<String, dynamic> json) => Limits(
  maxChildren: (json['max_children'] as num?)?.toInt(),
  maxStoriesPerMonth: (json['max_stories_per_month'] as num?)?.toInt(),
  maxAudioPlaysPerDay: (json['max_audio_plays_per_day'] as num?)?.toInt(),
);

Map<String, dynamic> _$LimitsToJson(Limits instance) => <String, dynamic>{
  'max_children': instance.maxChildren,
  'max_stories_per_month': instance.maxStoriesPerMonth,
  'max_audio_plays_per_day': instance.maxAudioPlaysPerDay,
};
