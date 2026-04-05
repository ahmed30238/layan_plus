// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_public_subscription_current_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPublicSubscriptionCurrentModel _$GetPublicSubscriptionCurrentModelFromJson(
  Map<String, dynamic> json,
) => GetPublicSubscriptionCurrentModel(
  id: json['id'],
  plan: json['plan'] == null
      ? null
      : Plan.fromJson(json['plan'] as Map<String, dynamic>),
  subscriptionPlan: json['subscription_plan'] == null
      ? null
      : Plan.fromJson(json['subscription_plan'] as Map<String, dynamic>),
  isYearly: json['is_yearly'] as bool?,
  status: json['status'],
  isActive: json['is_active'] as bool?,
  isFreePlan: json['is_free_plan'] as bool?,
  isPaidSubscription: json['is_paid_subscription'] as bool?,
  amountPaid: json['amount_paid'] as String?,
  currencyCode: json['currency_code'],
  currencySymbol: json['currency_symbol'] == null
      ? null
      : CurrencySymbol.fromJson(
          json['currency_symbol'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$GetPublicSubscriptionCurrentModelToJson(
  GetPublicSubscriptionCurrentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'plan': instance.plan,
  'subscription_plan': instance.subscriptionPlan,
  'is_yearly': instance.isYearly,
  'status': instance.status,
  'is_active': instance.isActive,
  'is_free_plan': instance.isFreePlan,
  'is_paid_subscription': instance.isPaidSubscription,
  'amount_paid': instance.amountPaid,
  'currency_code': instance.currencyCode,
  'currency_symbol': instance.currencySymbol,
};

CurrencySymbol _$CurrencySymbolFromJson(Map<String, dynamic> json) =>
    CurrencySymbol(ar: json['ar'] as String?, en: json['en'] as String?);

Map<String, dynamic> _$CurrencySymbolToJson(CurrencySymbol instance) =>
    <String, dynamic>{'ar': instance.ar, 'en': instance.en};

Plan _$PlanFromJson(Map<String, dynamic> json) => Plan(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] == null
      ? null
      : CurrencySymbol.fromJson(json['name'] as Map<String, dynamic>),
  status: json['status'] as bool?,
  isFree: json['is_free'] as bool?,
);

Map<String, dynamic> _$PlanToJson(Plan instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'status': instance.status,
  'is_free': instance.isFree,
};
