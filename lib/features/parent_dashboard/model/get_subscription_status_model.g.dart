// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_subscription_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSubscriptionStatusModel _$GetSubscriptionStatusModelFromJson(
  Map<String, dynamic> json,
) => GetSubscriptionStatusModel(
  isSubscribed: json['is_subscribed'] as bool?,
  subscription: json['subscription'],
  limits: json['limits'] == null
      ? null
      : Limits.fromJson(json['limits'] as Map<String, dynamic>),
  upgradeMessage: json['upgrade_message'] == null
      ? null
      : UpgradeMessage.fromJson(
          json['upgrade_message'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$GetSubscriptionStatusModelToJson(
  GetSubscriptionStatusModel instance,
) => <String, dynamic>{
  'is_subscribed': instance.isSubscribed,
  'subscription': instance.subscription,
  'limits': instance.limits,
  'upgrade_message': instance.upgradeMessage,
};

Limits _$LimitsFromJson(Map<String, dynamic> json) => Limits(
  maxChildren: (json['max_children'] as num?)?.toInt(),
  unlimitedAccents: json['unlimited_accents'] as bool?,
  maxStoriesPerMonth: (json['max_stories_per_month'] as num?)?.toInt(),
  maxAudioPlaysPerDay: (json['max_audio_plays_per_day'] as num?)?.toInt(),
);

Map<String, dynamic> _$LimitsToJson(Limits instance) => <String, dynamic>{
  'max_children': instance.maxChildren,
  'unlimited_accents': instance.unlimitedAccents,
  'max_stories_per_month': instance.maxStoriesPerMonth,
  'max_audio_plays_per_day': instance.maxAudioPlaysPerDay,
};

UpgradeMessage _$UpgradeMessageFromJson(Map<String, dynamic> json) =>
    UpgradeMessage(ar: json['ar'] as String?, en: json['en'] as String?);

Map<String, dynamic> _$UpgradeMessageToJson(UpgradeMessage instance) =>
    <String, dynamic>{'ar': instance.ar, 'en': instance.en};
