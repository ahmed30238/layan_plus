// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_dashboard_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentDashboardStatsModel _$ParentDashboardStatsModelFromJson(
  Map<String, dynamic> json,
) => ParentDashboardStatsModel(
  totalReadingTimeMinutes: (json['total_reading_time_minutes'] as num?)
      ?.toInt(),
  totalReadingTimeHours: (json['total_reading_time_hours'] as num?)?.toInt(),
  readingTimeChangePercent: (json['reading_time_change_percent'] as num?)
      ?.toDouble(),
  streakDays: (json['streak_days'] as num?)?.toInt(),
  bestStreakDays: (json['best_streak_days'] as num?)?.toInt(),
  completedStoriesCount: (json['completed_stories_count'] as num?)?.toInt(),
  newStoriesThisWeek: (json['new_stories_this_week'] as num?)?.toInt(),
  children: (json['children'] as List<dynamic>?)
      ?.map((e) => ChildInfo.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ParentDashboardStatsModelToJson(
  ParentDashboardStatsModel instance,
) => <String, dynamic>{
  'total_reading_time_minutes': instance.totalReadingTimeMinutes,
  'total_reading_time_hours': instance.totalReadingTimeHours,
  'reading_time_change_percent': instance.readingTimeChangePercent,
  'streak_days': instance.streakDays,
  'best_streak_days': instance.bestStreakDays,
  'completed_stories_count': instance.completedStoriesCount,
  'new_stories_this_week': instance.newStoriesThisWeek,
  'children': instance.children,
};

ChildInfo _$ChildInfoFromJson(Map<String, dynamic> json) => ChildInfo(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  avatar: json['avatar'],
  displayName: json['display_name'] as String?,
  isActive: json['is_active'] as bool?,
);

Map<String, dynamic> _$ChildInfoToJson(ChildInfo instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'avatar': instance.avatar,
  'display_name': instance.displayName,
  'is_active': instance.isActive,
};
