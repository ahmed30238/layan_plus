// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_dash_board_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChildDashBoardModel _$ChildDashBoardModelFromJson(Map<String, dynamic> json) =>
    ChildDashBoardModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      displayName: json['display_name'] as String?,
      childName: json['child_name'] as String?,
      level: (json['level'] as num?)?.toInt(),
      points: (json['points'] as num?)?.toInt(),
      totalPointsEarned: (json['total_points_earned'] as num?)?.toInt(),
      avatar: json['avatar'],
      hasPrize: json['has_prize'] as bool?,
      prize: json['prize'],
      streakDays: (json['streak_days'] as num?)?.toInt(),
      message: json['message'] as String?,
      goalMessage: json['goal_message'] as String?,
    );

Map<String, dynamic> _$ChildDashBoardModelToJson(ChildDashBoardModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'display_name': instance.displayName,
      'child_name': instance.childName,
      'level': instance.level,
      'points': instance.points,
      'total_points_earned': instance.totalPointsEarned,
      'avatar': instance.avatar,
      'has_prize': instance.hasPrize,
      'prize': instance.prize,
      'streak_days': instance.streakDays,
      'message': instance.message,
      'goal_message': instance.goalMessage,
    };