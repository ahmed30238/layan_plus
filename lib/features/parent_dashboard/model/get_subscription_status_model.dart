// To parse this JSON data, do
//
//     final getSubscriptionStatusModel = getSubscriptionStatusModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_subscription_status_model.g.dart';

GetSubscriptionStatusModel getSubscriptionStatusModelFromJson(String str) => GetSubscriptionStatusModel.fromJson(json.decode(str));

String getSubscriptionStatusModelToJson(GetSubscriptionStatusModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetSubscriptionStatusModel {
  @JsonKey(name: "is_subscribed")
  bool? isSubscribed;
  @JsonKey(name: "subscription")
  dynamic subscription;
  @JsonKey(name: "limits")
  Limits? limits;
  @JsonKey(name: "upgrade_message")
  UpgradeMessage? upgradeMessage;

  GetSubscriptionStatusModel({
    this.isSubscribed,
    this.subscription,
    this.limits,
    this.upgradeMessage,
  });

  factory GetSubscriptionStatusModel.fromJson(Map<String, dynamic> json) => _$GetSubscriptionStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSubscriptionStatusModelToJson(this);
}

@JsonSerializable()
class Limits {
  @JsonKey(name: "max_children")
  int? maxChildren;
  @JsonKey(name: "unlimited_accents")
  bool? unlimitedAccents;
  @JsonKey(name: "max_stories_per_month")
  int? maxStoriesPerMonth;
  @JsonKey(name: "max_audio_plays_per_day")
  int? maxAudioPlaysPerDay;

  Limits({
    this.maxChildren,
    this.unlimitedAccents,
    this.maxStoriesPerMonth,
    this.maxAudioPlaysPerDay,
  });

  factory Limits.fromJson(Map<String, dynamic> json) => _$LimitsFromJson(json);

  Map<String, dynamic> toJson() => _$LimitsToJson(this);
}

@JsonSerializable()
class UpgradeMessage {
  @JsonKey(name: "ar")
  String? ar;
  @JsonKey(name: "en")
  String? en;

  UpgradeMessage({
    this.ar,
    this.en,
  });

  factory UpgradeMessage.fromJson(Map<String, dynamic> json) => _$UpgradeMessageFromJson(json);

  Map<String, dynamic> toJson() => _$UpgradeMessageToJson(this);
}
