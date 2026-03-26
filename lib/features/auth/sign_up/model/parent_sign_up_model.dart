// To parse this JSON data, do
//
//     final parentSignUpModel = parentSignUpModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../login/model/login_model.dart';

part 'parent_sign_up_model.g.dart';

ParentSignUpModel parentSignUpModelFromJson(String str) => ParentSignUpModel.fromJson(json.decode(str));

String parentSignUpModelToJson(ParentSignUpModel data) => json.encode(data.toJson());

@JsonSerializable()
class ParentSignUpModel {
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "access")
  String? access;
  @JsonKey(name: "refresh")
  String? refresh;
  @JsonKey(name: "user")
  User? user;
  @JsonKey(name: "default_child_id")
  int? defaultChildId;

  ParentSignUpModel({
    this.message,
    this.access,
    this.refresh,
    this.user,
    this.defaultChildId,
  });

  factory ParentSignUpModel.fromJson(Map<String, dynamic> json) => _$ParentSignUpModelFromJson(json);

  Map<String, dynamic> toJson() => _$ParentSignUpModelToJson(this);
}
