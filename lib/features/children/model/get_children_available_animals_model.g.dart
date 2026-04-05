// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_children_available_animals_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetChildrenAvailableAnimalsModel _$GetChildrenAvailableAnimalsModelFromJson(
  Map<String, dynamic> json,
) => GetChildrenAvailableAnimalsModel(
  icon: json['icon'] as String?,
  id: json['id'] as String?,
  code: json['code'] as String?,
  displayName: json['display_name'] as String?,
  isAvailable: json['is_available'] as bool?,
);

Map<String, dynamic> _$GetChildrenAvailableAnimalsModelToJson(
  GetChildrenAvailableAnimalsModel instance,
) => <String, dynamic>{
  'icon': instance.icon,
  'id': instance.id,
  'code': instance.code,
  'display_name': instance.displayName,
  'is_available': instance.isAvailable,
};
