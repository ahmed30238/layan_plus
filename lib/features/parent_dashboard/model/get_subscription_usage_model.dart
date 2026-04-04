// To parse this JSON data, do
//
//     final getSubscriptionUsageModel = getSubscriptionUsageModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_subscription_usage_model.g.dart';

GetSubscriptionUsageModel getSubscriptionUsageModelFromJson(String str) => GetSubscriptionUsageModel.fromJson(json.decode(str));

String getSubscriptionUsageModelToJson(GetSubscriptionUsageModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetSubscriptionUsageModel {
  @JsonKey(name: "children_count")
  int? childrenCount;
  @JsonKey(name: "stories_read_this_month")
  int? storiesReadThisMonth;
  @JsonKey(name: "audio_plays_today")
  int? audioPlaysToday;
  @JsonKey(name: "limits")
  Limits? limits;
  @JsonKey(name: "can_add_child")
  bool? canAddChild;
  @JsonKey(name: "can_read_story")
  bool? canReadStory;
  @JsonKey(name: "can_play_audio")
  bool? canPlayAudio;

  GetSubscriptionUsageModel({
    this.childrenCount,
    this.storiesReadThisMonth,
    this.audioPlaysToday,
    this.limits,
    this.canAddChild,
    this.canReadStory,
    this.canPlayAudio,
  });

  factory GetSubscriptionUsageModel.fromJson(Map<String, dynamic> json) => _$GetSubscriptionUsageModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSubscriptionUsageModelToJson(this);
}

@JsonSerializable()
class Limits {
  @JsonKey(name: "max_children")
  int? maxChildren;
  @JsonKey(name: "max_stories_per_month")
  int? maxStoriesPerMonth;
  @JsonKey(name: "max_audio_plays_per_day")
  int? maxAudioPlaysPerDay;

  Limits({
    this.maxChildren,
    this.maxStoriesPerMonth,
    this.maxAudioPlaysPerDay,
  });

  factory Limits.fromJson(Map<String, dynamic> json) => _$LimitsFromJson(json);

  Map<String, dynamic> toJson() => _$LimitsToJson(this);
}
