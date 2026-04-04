// To parse this JSON data, do
//
//     final updateProfileSettingsModel = updateProfileSettingsModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'update_profile_settings_model.g.dart';

UpdateProfileSettingsModel updateProfileSettingsModelFromJson(String str) => UpdateProfileSettingsModel.fromJson(json.decode(str));

String updateProfileSettingsModelToJson(UpdateProfileSettingsModel data) => json.encode(data.toJson());

@JsonSerializable()
class UpdateProfileSettingsModel {
  @JsonKey(name: "max_children")
  int? maxChildren;
  @JsonKey(name: "daily_time_limit_minutes")
  dynamic dailyTimeLimitMinutes;
  @JsonKey(name: "allowed_start_time")
  dynamic allowedStartTime;
  @JsonKey(name: "allowed_end_time")
  dynamic allowedEndTime;
  @JsonKey(name: "receive_activity_reports")
  bool? receiveActivityReports;
  @JsonKey(name: "receive_achievement_notifications")
  bool? receiveAchievementNotifications;
  @JsonKey(name: "notification_settings")
  NotificationSettings? notificationSettings;

  UpdateProfileSettingsModel({
    this.maxChildren,
    this.dailyTimeLimitMinutes,
    this.allowedStartTime,
    this.allowedEndTime,
    this.receiveActivityReports,
    this.receiveAchievementNotifications,
    this.notificationSettings,
  });

  factory UpdateProfileSettingsModel.fromJson(Map<String, dynamic> json) => _$UpdateProfileSettingsModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileSettingsModelToJson(this);
}

@JsonSerializable()
class NotificationSettings {
  NotificationSettings();

  factory NotificationSettings.fromJson(Map<String, dynamic> json) => _$NotificationSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationSettingsToJson(this);
}
