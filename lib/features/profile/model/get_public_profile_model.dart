import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_public_profile_model.g.dart';

GetPublicProfileModel getPublicProfileModelFromJson(String str) => GetPublicProfileModel.fromJson(json.decode(str));

String getPublicProfileModelToJson(GetPublicProfileModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetPublicProfileModel {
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
  @JsonKey(name: "country")
  dynamic country;
  @JsonKey(name: "preferred_language")
  dynamic preferredLanguage;
  @JsonKey(name: "preferred_currency")
  dynamic preferredCurrency;
  @JsonKey(name: "currency")
  Currency? currency;
  @JsonKey(name: "children_count")
  int? childrenCount;
  @JsonKey(name: "date_joined")
  DateTime? dateJoined;

  GetPublicProfileModel({
    this.id,
    this.username,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.avatar,
    this.country,
    this.preferredLanguage,
    this.preferredCurrency,
    this.currency,
    this.childrenCount,
    this.dateJoined,
  });

  factory GetPublicProfileModel.fromJson(Map<String, dynamic> json) => _$GetPublicProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPublicProfileModelToJson(this);
}

@JsonSerializable()
class Currency {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "code")
  String? code;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "symbol")
  String? symbol;

  Currency({
    this.id,
    this.code,
    this.name,
    this.symbol,
  });

  factory Currency.fromJson(Map<String, dynamic> json) => _$CurrencyFromJson(json);

  Map<String, dynamic> toJson() => _$CurrencyToJson(this);
}
