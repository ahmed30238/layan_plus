// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProfileSettingsModel _$UpdateProfileSettingsModelFromJson(
  Map<String, dynamic> json,
) => UpdateProfileSettingsModel(
  maxChildren: (json['max_children'] as num?)?.toInt(),
  dailyTimeLimitMinutes: json['daily_time_limit_minutes'],
  allowedStartTime: json['allowed_start_time'],
  allowedEndTime: json['allowed_end_time'],
  receiveActivityReports: json['receive_activity_reports'] as bool?,
  receiveAchievementNotifications:
      json['receive_achievement_notifications'] as bool?,
  notificationSettings: json['notification_settings'] == null
      ? null
      : NotificationSettings.fromJson(
          json['notification_settings'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$UpdateProfileSettingsModelToJson(
  UpdateProfileSettingsModel instance,
) => <String, dynamic>{
  'max_children': instance.maxChildren,
  'daily_time_limit_minutes': instance.dailyTimeLimitMinutes,
  'allowed_start_time': instance.allowedStartTime,
  'allowed_end_time': instance.allowedEndTime,
  'receive_activity_reports': instance.receiveActivityReports,
  'receive_achievement_notifications': instance.receiveAchievementNotifications,
  'notification_settings': instance.notificationSettings,
};

NotificationSettings _$NotificationSettingsFromJson(
  Map<String, dynamic> json,
) => NotificationSettings();

Map<String, dynamic> _$NotificationSettingsToJson(
  NotificationSettings instance,
) => <String, dynamic>{};
