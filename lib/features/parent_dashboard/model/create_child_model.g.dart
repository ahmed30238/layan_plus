// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_child_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateChildModel _$CreateChildModelFromJson(Map<String, dynamic> json) =>
    CreateChildModel(
      name: json['name'] as String?,
      displayName: json['display_name'] as String?,
      avatar: json['avatar'],
      birthDate: json['birth_date'] == null
          ? null
          : DateTime.parse(json['birth_date'] as String),
      gender: json['gender'] as String?,
      animalCode: (json['animal_code'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$CreateChildModelToJson(CreateChildModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'display_name': instance.displayName,
      'avatar': instance.avatar,
      'birth_date': instance.birthDate?.toIso8601String(),
      'gender': instance.gender,
      'animal_code': instance.animalCode,
    };
