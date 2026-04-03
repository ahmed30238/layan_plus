// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_stories_free_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStoriesFreeModel _$GetStoriesFreeModelFromJson(Map<String, dynamic> json) =>
    GetStoriesFreeModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      label: json['label'] as String?,
      thumbnail: json['thumbnail'] as String?,
      linkedAdventureId: (json['linked_adventure_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetStoriesFreeModelToJson(
  GetStoriesFreeModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'label': instance.label,
  'thumbnail': instance.thumbnail,
  'linked_adventure_id': instance.linkedAdventureId,
};
