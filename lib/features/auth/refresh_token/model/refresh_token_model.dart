import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'refresh_token_model.g.dart';

RefreshTokenModel refreshTokenModelFromJson(String str) => RefreshTokenModel.fromJson(json.decode(str));

String refreshTokenModelToJson(RefreshTokenModel data) => json.encode(data.toJson());

@JsonSerializable()
class RefreshTokenModel {
  @JsonKey(name: "access")
  String? access;
  @JsonKey(name: "refresh")
  String? refresh;
  @JsonKey(name: "message")
  String? message;

  RefreshTokenModel({
    this.access,
    this.refresh,
    this.message,
  });

  factory RefreshTokenModel.fromJson(Map<String, dynamic> json) => _$RefreshTokenModelFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshTokenModelToJson(this);
}
