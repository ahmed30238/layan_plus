import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_profile_model.g.dart';

GetProfileModel getProfileModelFromJson(String str) =>
    GetProfileModel.fromJson(json.decode(str));

String getProfileModelToJson(GetProfileModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class GetProfileModel {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "username")
  String? username;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "role")
  String? role;
  @JsonKey(name: "country")
  dynamic country;
  @JsonKey(name: "preferred_language")
  dynamic preferredLanguage;
  @JsonKey(name: "preferred_currency")
  dynamic preferredCurrency;
  @JsonKey(name: "preferred_language_code")
  dynamic preferredLanguageCode;
  @JsonKey(name: "preferred_language_name")
  dynamic preferredLanguageName;
  @JsonKey(name: "is_email_verified")
  bool? isEmailVerified;
  @JsonKey(name: "is_phone_verified")
  bool? isPhoneVerified;
  @JsonKey(name: "children_count")
  int? childrenCount;
  @JsonKey(name: "date_joined")
  DateTime? dateJoined;
  @JsonKey(name: "last_login")
  dynamic lastLogin;

  GetProfileModel({
    this.id,
    this.username,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.avatar,
    this.role,
    this.country,
    this.preferredLanguage,
    this.preferredCurrency,
    this.preferredLanguageCode,
    this.preferredLanguageName,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.childrenCount,
    this.dateJoined,
    this.lastLogin,
  });

  factory GetProfileModel.fromJson(Map<String, dynamic> json) =>
      _$GetProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProfileModelToJson(this);
}
