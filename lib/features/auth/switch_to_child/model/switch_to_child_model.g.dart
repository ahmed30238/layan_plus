// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'switch_to_child_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SwitchToChildModel _$SwitchToChildModelFromJson(Map<String, dynamic> json) =>
    SwitchToChildModel(
      child: json['child'] == null
          ? null
          : Child.fromJson(json['child'] as Map<String, dynamic>),
      parent: json['parent'] == null
          ? null
          : Parent.fromJson(json['parent'] as Map<String, dynamic>),
      dashboard: json['dashboard'] == null
          ? null
          : Dashboard.fromJson(json['dashboard'] as Map<String, dynamic>),
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
      message: json['message'] as String?,
      isDefaultChild: json['is_default_child'] as bool?,
    );

Map<String, dynamic> _$SwitchToChildModelToJson(SwitchToChildModel instance) =>
    <String, dynamic>{
      'child': instance.child,
      'parent': instance.parent,
      'dashboard': instance.dashboard,
      'access': instance.access,
      'refresh': instance.refresh,
      'message': instance.message,
      'is_default_child': instance.isDefaultChild,
    };

Child _$ChildFromJson(Map<String, dynamic> json) => Child(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  displayName: json['display_name'] as String?,
  avatar: json['avatar'],
  birthDate: json['birth_date'],
  gender: json['gender'] as String?,
  animalCode: json['animal_code'] as String?,
  animalCodeDisplay: json['animal_code_display'] as String?,
  level: (json['level'] as num?)?.toInt(),
  points: (json['points'] as num?)?.toInt(),
  totalPointsEarned: (json['total_points_earned'] as num?)?.toInt(),
  activePrize: json['active_prize'],
  prizePointsGoal: (json['prize_points_goal'] as num?)?.toInt(),
  prize: json['prize'],
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'display_name': instance.displayName,
  'avatar': instance.avatar,
  'birth_date': instance.birthDate,
  'gender': instance.gender,
  'animal_code': instance.animalCode,
  'animal_code_display': instance.animalCodeDisplay,
  'level': instance.level,
  'points': instance.points,
  'total_points_earned': instance.totalPointsEarned,
  'active_prize': instance.activePrize,
  'prize_points_goal': instance.prizePointsGoal,
  'prize': instance.prize,
  'created_at': instance.createdAt?.toIso8601String(),
};

Dashboard _$DashboardFromJson(Map<String, dynamic> json) => Dashboard(
  childName: json['child_name'] as String?,
  hasPrize: json['has_prize'] as bool?,
  prize: json['prize'],
  points: (json['points'] as num?)?.toInt(),
  streakDays: (json['streak_days'] as num?)?.toInt(),
  message: json['message'] as String?,
  goalMessage: json['goal_message'] == null
      ? null
      : GoalMessage.fromJson(json['goal_message'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DashboardToJson(Dashboard instance) => <String, dynamic>{
  'child_name': instance.childName,
  'has_prize': instance.hasPrize,
  'prize': instance.prize,
  'points': instance.points,
  'streak_days': instance.streakDays,
  'message': instance.message,
  'goal_message': instance.goalMessage,
};

GoalMessage _$GoalMessageFromJson(Map<String, dynamic> json) =>
    GoalMessage(ar: json['ar'] as String?, en: json['en'] as String?);

Map<String, dynamic> _$GoalMessageToJson(GoalMessage instance) =>
    <String, dynamic>{'ar': instance.ar, 'en': instance.en};

Parent _$ParentFromJson(Map<String, dynamic> json) => Parent(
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

Map<String, dynamic> _$ParentToJson(Parent instance) => <String, dynamic>{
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
