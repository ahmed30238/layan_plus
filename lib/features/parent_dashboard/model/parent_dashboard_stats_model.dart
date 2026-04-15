import 'package:json_annotation/json_annotation.dart';

part 'parent_dashboard_stats_model.g.dart';

@JsonSerializable()
class ParentDashboardStatsModel {
  @JsonKey(name: "total_reading_time_minutes")
  int? totalReadingTimeMinutes;
  @JsonKey(name: "total_reading_time_hours")
  int? totalReadingTimeHours;
  @JsonKey(name: "reading_time_change_percent")
  double? readingTimeChangePercent;
  @JsonKey(name: "streak_days")
  int? streakDays;
  @JsonKey(name: "best_streak_days")
  int? bestStreakDays;
  @JsonKey(name: "completed_stories_count")
  int? completedStoriesCount;
  @JsonKey(name: "new_stories_this_week")
  int? newStoriesThisWeek;
  @JsonKey(name: "children")
  List<ChildInfo>? children;

  ParentDashboardStatsModel({
    this.totalReadingTimeMinutes,
    this.totalReadingTimeHours,
    this.readingTimeChangePercent,
    this.streakDays,
    this.bestStreakDays,
    this.completedStoriesCount,
    this.newStoriesThisWeek,
    this.children,
  });

  factory ParentDashboardStatsModel.fromJson(Map<String, dynamic> json) =>
      _$ParentDashboardStatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ParentDashboardStatsModelToJson(this);
}

@JsonSerializable()
class ChildInfo {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "is_active")
  bool? isActive;

  ChildInfo({
    this.id,
    this.name,
    this.avatar,
    this.displayName,
    this.isActive,
  });

  factory ChildInfo.fromJson(Map<String, dynamic> json) =>
      _$ChildInfoFromJson(json);

  Map<String, dynamic> toJson() => _$ChildInfoToJson(this);
}