// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentLoginModel _$ParentLoginModelFromJson(Map<String, dynamic> json) =>
    ParentLoginModel(
      user: json['user'] == null
          ? null
          : json['user'] is User
              ? json['user'] as User
              : User.fromJson(json['user'] as Map<String, dynamic>),
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
      message: json['message'] as String?,
      defaultChildId: (json['default_child_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ParentLoginModelToJson(ParentLoginModel instance) =>
    <String, dynamic>{
      'user': instance.user,
      'access': instance.access,
      'refresh': instance.refresh,
      'message': instance.message,
      'default_child_id': instance.defaultChildId,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num?)?.toInt(),
  username: json['username'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  avatar: json['avatar'],
  role: json['role'] as String?,
  country: json['country'],
  preferredLanguage: json['preferred_language'],
  preferredCurrency: json['preferred_currency'],
  preferredLanguageCode: json['preferred_language_code'],
  preferredLanguageName: json['preferred_language_name'],
  isEmailVerified: json['is_email_verified'] as bool?,
  isPhoneVerified: json['is_phone_verified'] as bool?,
  childrenCount: (json['children_count'] as num?)?.toInt(),
  dateJoined: json['date_joined'] == null
      ? null
      : DateTime.parse(json['date_joined'] as String),
  lastLogin: json['last_login'],
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'phone': instance.phone,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'avatar': instance.avatar,
  'role': instance.role,
  'country': instance.country,
  'preferred_language': instance.preferredLanguage,
  'preferred_currency': instance.preferredCurrency,
  'preferred_language_code': instance.preferredLanguageCode,
  'preferred_language_name': instance.preferredLanguageName,
  'is_email_verified': instance.isEmailVerified,
  'is_phone_verified': instance.isPhoneVerified,
  'children_count': instance.childrenCount,
  'date_joined': instance.dateJoined?.toIso8601String(),
  'last_login': instance.lastLogin,
};
