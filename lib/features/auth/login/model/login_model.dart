import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'login_model.g.dart';

ParentLoginModel loginModelFromJson(String str) =>
    ParentLoginModel.fromJson(json.decode(str));

String loginModelToJson(ParentLoginModel data) => json.encode(data.toJson());

@JsonSerializable()
class ParentLoginModel {
  @JsonKey(name: "user", fromJson: _userFromJson)
  User? user;
  @JsonKey(name: "access")
  String? access;
  @JsonKey(name: "refresh")
  String? refresh;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "default_child_id")
  int? defaultChildId;

  ParentLoginModel({
    this.user,
    this.access,
    this.refresh,
    this.message,
    this.defaultChildId,
  });

  static User? _userFromJson(dynamic json) {
    if (json == null) return null;
    if (json is User) return json;
    return User.fromJson(json as Map<String, dynamic>);
  }

  factory ParentLoginModel.fromJson(Map<String, dynamic> json) =>
      _$ParentLoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$ParentLoginModelToJson(this);
}

@JsonSerializable()
class User {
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

  User({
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

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
