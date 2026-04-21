// To parse this JSON data, do
//
//     final createChildModel = createChildModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'create_child_model.g.dart';

CreateChildModel createChildModelFromJson(dynamic data) {
  if (data is Map<String, dynamic>) {
    return CreateChildModel.fromJson(data);
  }
  if (data is String) {
    return CreateChildModel.fromJson(json.decode(data) as Map<String, dynamic>);
  }
  throw ArgumentError(
    'Expected Map<String, dynamic> or String, got ${data.runtimeType}',
  );
}

String createChildModelToJson(CreateChildModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class CreateChildModel {
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "birth_date")
  DateTime? birthDate;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "animal_code")
  List<String>? animalCode;

  CreateChildModel({
    this.name,
    this.displayName,
    this.avatar,
    this.birthDate,
    this.gender,
    this.animalCode,
  });

  factory CreateChildModel.fromJson(Map<String, dynamic> json) =>
      _$CreateChildModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreateChildModelToJson(this);
}
