// To parse this JSON data, do
//
//     final getCurrentSubscriptionModel = getCurrentSubscriptionModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_current_subscription_model.g.dart';

GetCurrentSubscriptionModel getCurrentSubscriptionModelFromJson(String str) => GetCurrentSubscriptionModel.fromJson(json.decode(str));

String getCurrentSubscriptionModelToJson(GetCurrentSubscriptionModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetCurrentSubscriptionModel {
  @JsonKey(name: "id")
  dynamic id;
  @JsonKey(name: "plan")
  Plan? plan;
  @JsonKey(name: "subscription_plan")
  Plan? subscriptionPlan;
  @JsonKey(name: "is_yearly")
  bool? isYearly;
  @JsonKey(name: "is_active")
  bool? isActive;
  @JsonKey(name: "is_free_plan")
  bool? isFreePlan;

  GetCurrentSubscriptionModel({
    this.id,
    this.plan,
    this.subscriptionPlan,
    this.isYearly,
    this.isActive,
    this.isFreePlan,
  });

  factory GetCurrentSubscriptionModel.fromJson(Map<String, dynamic> json) => _$GetCurrentSubscriptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetCurrentSubscriptionModelToJson(this);
}

@JsonSerializable()
class Plan {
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

  Plan({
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

  factory Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);

  Map<String, dynamic> toJson() => _$PlanToJson(this);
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
