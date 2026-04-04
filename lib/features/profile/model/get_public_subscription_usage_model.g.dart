// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_public_subscription_usage_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPublicSubscriptionUsageModel _$GetPublicSubscriptionUsageModelFromJson(
  Map<String, dynamic> json,
) => GetPublicSubscriptionUsageModel(
  childrenCount: (json['children_count'] as num?)?.toInt(),
  storiesReadThisMonth: (json['stories_read_this_month'] as num?)?.toInt(),
  audioPlaysToday: (json['audio_plays_today'] as num?)?.toInt(),
  canAddChild: json['can_add_child'] as bool?,
  canReadStory: json['can_read_story'] as bool?,
  canPlayAudio: json['can_play_audio'] as bool?,
  today: json['today'] == null
      ? null
      : ThisMonth.fromJson(json['today'] as Map<String, dynamic>),
  thisMonth: json['this_month'] == null
      ? null
      : ThisMonth.fromJson(json['this_month'] as Map<String, dynamic>),
  children: (json['children'] as List<dynamic>?)
      ?.map((e) => Child.fromJson(e as Map<String, dynamic>))
      .toList(),
  totals: json['totals'] == null
      ? null
      : Totals.fromJson(json['totals'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetPublicSubscriptionUsageModelToJson(
  GetPublicSubscriptionUsageModel instance,
) => <String, dynamic>{
  'children_count': instance.childrenCount,
  'stories_read_this_month': instance.storiesReadThisMonth,
  'audio_plays_today': instance.audioPlaysToday,
  'can_add_child': instance.canAddChild,
  'can_read_story': instance.canReadStory,
  'can_play_audio': instance.canPlayAudio,
  'today': instance.today,
  'this_month': instance.thisMonth,
  'children': instance.children,
  'totals': instance.totals,
};

Child _$ChildFromJson(Map<String, dynamic> json) => Child(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  displayName: json['display_name'] as String?,
  avatar: json['avatar'],
  totalPagesRead: (json['total_pages_read'] as num?)?.toInt(),
  totalStoriesRead: (json['total_stories_read'] as num?)?.toInt(),
  totalStoriesCompleted: (json['total_stories_completed'] as num?)?.toInt(),
  totalPointsEarned: (json['total_points_earned'] as num?)?.toInt(),
  currentStreakDays: (json['current_streak_days'] as num?)?.toInt(),
  totalStreakDays: (json['total_streak_days'] as num?)?.toInt(),
  history: json['history'] as List<dynamic>?,
);

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'display_name': instance.displayName,
  'avatar': instance.avatar,
  'total_pages_read': instance.totalPagesRead,
  'total_stories_read': instance.totalStoriesRead,
  'total_stories_completed': instance.totalStoriesCompleted,
  'total_points_earned': instance.totalPointsEarned,
  'current_streak_days': instance.currentStreakDays,
  'total_streak_days': instance.totalStreakDays,
  'history': instance.history,
};

ThisMonth _$ThisMonthFromJson(Map<String, dynamic> json) => ThisMonth(
  storiesRead: (json['stories_read'] as num?)?.toInt(),
  audioPlays: (json['audio_plays'] as num?)?.toInt(),
);

Map<String, dynamic> _$ThisMonthToJson(ThisMonth instance) => <String, dynamic>{
  'stories_read': instance.storiesRead,
  'audio_plays': instance.audioPlays,
};

Totals _$TotalsFromJson(Map<String, dynamic> json) => Totals(
  totalPagesRead: (json['total_pages_read'] as num?)?.toInt(),
  totalStoriesRead: (json['total_stories_read'] as num?)?.toInt(),
  totalPointsEarned: (json['total_points_earned'] as num?)?.toInt(),
  totalStreakDays: (json['total_streak_days'] as num?)?.toInt(),
);

Map<String, dynamic> _$TotalsToJson(Totals instance) => <String, dynamic>{
  'total_pages_read': instance.totalPagesRead,
  'total_stories_read': instance.totalStoriesRead,
  'total_points_earned': instance.totalPointsEarned,
  'total_streak_days': instance.totalStreakDays,
};
