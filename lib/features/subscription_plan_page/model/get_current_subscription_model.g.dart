// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_current_subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCurrentSubscriptionModel _$GetCurrentSubscriptionModelFromJson(
  Map<String, dynamic> json,
) => GetCurrentSubscriptionModel(
  id: json['id'],
  plan: json['plan'] == null
      ? null
      : Plan.fromJson(json['plan'] as Map<String, dynamic>),
  subscriptionPlan: json['subscription_plan'] == null
      ? null
      : Plan.fromJson(json['subscription_plan'] as Map<String, dynamic>),
  isYearly: json['is_yearly'] as bool?,
  isActive: json['is_active'] as bool?,
  isFreePlan: json['is_free_plan'] as bool?,
);

Map<String, dynamic> _$GetCurrentSubscriptionModelToJson(
  GetCurrentSubscriptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'plan': instance.plan,
  'subscription_plan': instance.subscriptionPlan,
  'is_yearly': instance.isYearly,
  'is_active': instance.isActive,
  'is_free_plan': instance.isFreePlan,
};

Plan _$PlanFromJson(Map<String, dynamic> json) => Plan(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : Description.fromJson(json['name'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : Description.fromJson(json['description'] as Map<String, dynamic>),
  priceMonthly: json['price_monthly'] as String?,
  priceYearly: json['price_yearly'] as String?,
  currencyCode: json['currency_code'] as String?,
  currencySymbol: json['currency_symbol'] == null
      ? null
      : CurrencySymbol.fromJson(
          json['currency_symbol'] as Map<String, dynamic>,
        ),
  featuresJson: (json['features_json'] as List<dynamic>?)
      ?.map((e) => Description.fromJson(e as Map<String, dynamic>))
      .toList(),
  isFree: json['is_free'] as bool?,
  isPopular: json['is_popular'] as bool?,
  isActive: json['is_active'] as bool?,
  colorTheme: json['color_theme'] as String?,
);

Map<String, dynamic> _$PlanToJson(Plan instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'price_monthly': instance.priceMonthly,
  'price_yearly': instance.priceYearly,
  'currency_code': instance.currencyCode,
  'currency_symbol': instance.currencySymbol,
  'features_json': instance.featuresJson,
  'is_free': instance.isFree,
  'is_popular': instance.isPopular,
  'is_active': instance.isActive,
  'color_theme': instance.colorTheme,
};

CurrencySymbol _$CurrencySymbolFromJson(Map<String, dynamic> json) =>
    CurrencySymbol(ar: json['ar'] as String?, en: json['en'] as String?);

Map<String, dynamic> _$CurrencySymbolToJson(CurrencySymbol instance) =>
    <String, dynamic>{'ar': instance.ar, 'en': instance.en};
