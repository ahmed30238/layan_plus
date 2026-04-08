// To parse this JSON data, do
//
//     final getSubscriptionPlanRetrieveModel = getSubscriptionPlanRetrieveModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_subscription_plan_retrieve_model.g.dart';

GetSubscriptionPlanRetrieveModel getSubscriptionPlanRetrieveModelFromJson(String str) => GetSubscriptionPlanRetrieveModel.fromJson(json.decode(str));

String getSubscriptionPlanRetrieveModelToJson(GetSubscriptionPlanRetrieveModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetSubscriptionPlanRetrieveModel {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  Description? name;
  @JsonKey(name: "description")
  Description? description;
  @JsonKey(name: "price_monthly")
  String? priceMonthly;
  @JsonKey(name: "price_yearly")
  String? priceYearly;
  @JsonKey(name: "currency_code")
  String? currencyCode;
  @JsonKey(name: "currency_symbol")
  CurrencySymbol? currencySymbol;
  @JsonKey(name: "features_json")
  List<Description>? featuresJson;
  @JsonKey(name: "is_free")
  bool? isFree;
  @JsonKey(name: "is_popular")
  bool? isPopular;
  @JsonKey(name: "is_active")
  bool? isActive;
  @JsonKey(name: "color_theme")
  String? colorTheme;

  GetSubscriptionPlanRetrieveModel({
    this.id,
    this.name,
    this.description,
    this.priceMonthly,
    this.priceYearly,
    this.currencyCode,
    this.currencySymbol,
    this.featuresJson,
    this.isFree,
    this.isPopular,
    this.isActive,
    this.colorTheme,
  });

  factory GetSubscriptionPlanRetrieveModel.fromJson(Map<String, dynamic> json) => _$GetSubscriptionPlanRetrieveModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSubscriptionPlanRetrieveModelToJson(this);
}

@JsonSerializable()
class CurrencySymbol {
  @JsonKey(name: "ar")
  String? ar;
  @JsonKey(name: "en")
  String? en;

  CurrencySymbol({
    this.ar,
    this.en,
  });

  factory CurrencySymbol.fromJson(Map<String, dynamic> json) => _$CurrencySymbolFromJson(json);

  Map<String, dynamic> toJson() => _$CurrencySymbolToJson(this);
}

