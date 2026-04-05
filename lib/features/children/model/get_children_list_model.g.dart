// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_children_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetChildrenListModel _$GetChildrenListModelFromJson(
  Map<String, dynamic> json,
) => GetChildrenListModel(
  count: (json['count'] as num?)?.toInt(),
  next: json['next'],
  previous: json['previous'],
  results: (json['results'] as List<dynamic>?)
      ?.map((e) => Result.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetChildrenListModelToJson(
  GetChildrenListModel instance,
) => <String, dynamic>{
  'count': instance.count,
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results,
};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  avatar: json['avatar'],
  birthDate: json['birth_date'],
  gender: json['gender'] as String?,
  level: (json['level'] as num?)?.toInt(),
  points: (json['points'] as num?)?.toInt(),
  totalPointsEarned: (json['total_points_earned'] as num?)?.toInt(),
  age: (json['age'] as num?)?.toInt(),
  displayName: json['display_name'] as String?,
  animalCode: (json['animal_code'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  prizePointsGoal: (json['prize_points_goal'] as num?)?.toInt(),
  prize: json['prize'],
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
  isDefaultChild: json['is_default_child'] as bool?,
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'avatar': instance.avatar,
  'birth_date': instance.birthDate,
  'gender': instance.gender,
  'level': instance.level,
  'points': instance.points,
  'total_points_earned': instance.totalPointsEarned,
  'age': instance.age,
  'display_name': instance.displayName,
  'animal_code': instance.animalCode,
  'prize_points_goal': instance.prizePointsGoal,
  'prize': instance.prize,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
  'is_default_child': instance.isDefaultChild,
};
