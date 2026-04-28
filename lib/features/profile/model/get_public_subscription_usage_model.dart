import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_public_subscription_usage_model.g.dart';

GetPublicSubscriptionUsageModel getPublicSubscriptionUsageModelFromJson(
  String str,
) => GetPublicSubscriptionUsageModel.fromJson(json.decode(str));

String getPublicSubscriptionUsageModelToJson(
  GetPublicSubscriptionUsageModel data,
) => json.encode(data.toJson());

@JsonSerializable()
class GetPublicSubscriptionUsageModel {
  @JsonKey(name: "children_count")
  int? childrenCount;
  @JsonKey(name: "stories_read_this_month")
  int? storiesReadThisMonth;
  @JsonKey(name: "audio_plays_today")
  int? audioPlaysToday;
  @JsonKey(name: "can_add_child")
  bool? canAddChild;
  @JsonKey(name: "can_read_story")
  bool? canReadStory;
  @JsonKey(name: "can_play_audio")
  bool? canPlayAudio;
  @JsonKey(name: "today")
  ThisMonth? today;
  @JsonKey(name: "this_month")
  ThisMonth? thisMonth;
  @JsonKey(name: "children")
  List<Child>? children;
  @JsonKey(name: "totals")
  Totals? totals;

  GetPublicSubscriptionUsageModel({
    this.childrenCount,
    this.storiesReadThisMonth,
    this.audioPlaysToday,
    this.canAddChild,
    this.canReadStory,
    this.canPlayAudio,
    this.today,
    this.thisMonth,
    this.children,
    this.totals,
  });

  factory GetPublicSubscriptionUsageModel.fromJson(Map<String, dynamic> json) =>
      _$GetPublicSubscriptionUsageModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetPublicSubscriptionUsageModelToJson(this);
}

@JsonSerializable()
class Child {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "total_pages_read")
  int? totalPagesRead;
  @JsonKey(name: "total_stories_read")
  int? totalStoriesRead;
  @JsonKey(name: "total_stories_completed")
  int? totalStoriesCompleted;
  @JsonKey(name: "total_points_earned")
  int? totalPointsEarned;
  @JsonKey(name: "current_streak_days")
  int? currentStreakDays;
  @JsonKey(name: "total_streak_days")
  int? totalStreakDays;
  @JsonKey(name: "history")
  List<dynamic>? history;

  Child({
    this.id,
    this.name,
    this.displayName,
    this.avatar,
    this.totalPagesRead,
    this.totalStoriesRead,
    this.totalStoriesCompleted,
    this.totalPointsEarned,
    this.currentStreakDays,
    this.totalStreakDays,
    this.history,
  });

  factory Child.fromJson(Map<String, dynamic> json) => _$ChildFromJson(json);

  Map<String, dynamic> toJson() => _$ChildToJson(this);
}

@JsonSerializable()
class ThisMonth {
  @JsonKey(name: "stories_read")
  int? storiesRead;
  @JsonKey(name: "audio_plays")
  int? audioPlays;

  ThisMonth({this.storiesRead, this.audioPlays});

  factory ThisMonth.fromJson(Map<String, dynamic> json) =>
      _$ThisMonthFromJson(json);

  Map<String, dynamic> toJson() => _$ThisMonthToJson(this);
}

@JsonSerializable()
class Totals {
  @JsonKey(name: "total_pages_read")
  int? totalPagesRead;
  @JsonKey(name: "total_stories_read")
  int? totalStoriesRead;
  @JsonKey(name: "total_points_earned")
  int? totalPointsEarned;
  @JsonKey(name: "total_streak_days")
  int? totalStreakDays;

  Totals({
    this.totalPagesRead,
    this.totalStoriesRead,
    this.totalPointsEarned,
    this.totalStreakDays,
  });

  factory Totals.fromJson(Map<String, dynamic> json) => _$TotalsFromJson(json);

  Map<String, dynamic> toJson() => _$TotalsToJson(this);
}
