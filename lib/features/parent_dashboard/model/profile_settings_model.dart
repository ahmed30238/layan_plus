import 'package:json_annotation/json_annotation.dart';

part 'profile_settings_model.g.dart';

@JsonSerializable()
class ProfileSettingsModel {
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

  ProfileSettingsModel({
    this.maxChildren,
    this.dailyTimeLimitMinutes,
    this.allowedStartTime,
    this.allowedEndTime,
    this.receiveActivityReports,
    this.receiveAchievementNotifications,
    this.notificationSettings,
  });

  factory ProfileSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileSettingsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileSettingsModelToJson(this);
}

@JsonSerializable()
class NotificationSettings {
  NotificationSettings();

  factory NotificationSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationSettingsToJson(this);
}
