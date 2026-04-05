// To parse this JSON data, do
//
//     final getChildrenAvailableAnimalsModel = getChildrenAvailableAnimalsModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_children_available_animals_model.g.dart';

List<GetChildrenAvailableAnimalsModel> getChildrenAvailableAnimalsModelFromJson(String str) => List<GetChildrenAvailableAnimalsModel>.from(json.decode(str).map((x) => GetChildrenAvailableAnimalsModel.fromJson(x)));

String getChildrenAvailableAnimalsModelToJson(List<GetChildrenAvailableAnimalsModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetChildrenAvailableAnimalsModel {
  @JsonKey(name: "icon")
  String? icon;
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "code")
  String? code;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "is_available")
  bool? isAvailable;

  GetChildrenAvailableAnimalsModel({
    this.icon,
    this.id,
    this.code,
    this.displayName,
    this.isAvailable,
  });

  factory GetChildrenAvailableAnimalsModel.fromJson(Map<String, dynamic> json) => _$GetChildrenAvailableAnimalsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetChildrenAvailableAnimalsModelToJson(this);
}
