// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parent_sign_up_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParentSignUpModel _$ParentSignUpModelFromJson(Map<String, dynamic> json) =>
    ParentSignUpModel(
      message: json['message'] as String?,
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      defaultChildId: (json['default_child_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ParentSignUpModelToJson(ParentSignUpModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'access': instance.access,
      'refresh': instance.refresh,
      'user': instance.user,
      'default_child_id': instance.defaultChildId,
    };
