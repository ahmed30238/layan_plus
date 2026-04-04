// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_public_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPublicProfileModel _$GetPublicProfileModelFromJson(
  Map<String, dynamic> json,
) => GetPublicProfileModel(
  id: (json['id'] as num?)?.toInt(),
  username: json['username'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  avatar: json['avatar'],
  country: json['country'],
  preferredLanguage: json['preferred_language'],
  preferredCurrency: json['preferred_currency'],
  currency: json['currency'] == null
      ? null
      : Currency.fromJson(json['currency'] as Map<String, dynamic>),
  childrenCount: (json['children_count'] as num?)?.toInt(),
  dateJoined: json['date_joined'] == null
      ? null
      : DateTime.parse(json['date_joined'] as String),
);

Map<String, dynamic> _$GetPublicProfileModelToJson(
  GetPublicProfileModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'phone': instance.phone,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'avatar': instance.avatar,
  'country': instance.country,
  'preferred_language': instance.preferredLanguage,
  'preferred_currency': instance.preferredCurrency,
  'currency': instance.currency,
  'children_count': instance.childrenCount,
  'date_joined': instance.dateJoined?.toIso8601String(),
};

Currency _$CurrencyFromJson(Map<String, dynamic> json) => Currency(
  id: (json['id'] as num?)?.toInt(),
  code: json['code'] as String?,
  name: json['name'] as String?,
  symbol: json['symbol'] as String?,
);

Map<String, dynamic> _$CurrencyToJson(Currency instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'symbol': instance.symbol,
};
