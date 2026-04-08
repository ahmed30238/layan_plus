// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_subscription_plans_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSubscriptionPlansListModel _$GetSubscriptionPlansListModelFromJson(
  Map<String, dynamic> json,
) => GetSubscriptionPlansListModel(
  count: (json['count'] as num?)?.toInt(),
  next: json['next'],
  previous: json['previous'],
  results: (json['results'] as List<dynamic>?)
      ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetSubscriptionPlansListModelToJson(
  GetSubscriptionPlansListModel instance,
) => <String, dynamic>{
  'count': instance.count,
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results,
};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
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

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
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
