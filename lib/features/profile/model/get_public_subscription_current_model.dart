import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_public_subscription_current_model.g.dart';

GetPublicSubscriptionCurrentModel getPublicSubscriptionCurrentModelFromJson(String str) => GetPublicSubscriptionCurrentModel.fromJson(json.decode(str));

String getPublicSubscriptionCurrentModelToJson(GetPublicSubscriptionCurrentModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetPublicSubscriptionCurrentModel {
  @JsonKey(name: "id")
  dynamic id;
  @JsonKey(name: "plan")
  Plan? plan;
  @JsonKey(name: "subscription_plan")
  Plan? subscriptionPlan;
  @JsonKey(name: "is_yearly")
  bool? isYearly;
  @JsonKey(name: "status")
  dynamic status;
  @JsonKey(name: "is_active")
  bool? isActive;
  @JsonKey(name: "is_free_plan")
  bool? isFreePlan;
  @JsonKey(name: "is_paid_subscription")
  bool? isPaidSubscription;
  @JsonKey(name: "amount_paid")
  String? amountPaid;
  @JsonKey(name: "currency_code")
  dynamic currencyCode;
  @JsonKey(name: "currency_symbol")
  CurrencySymbol? currencySymbol;

  GetPublicSubscriptionCurrentModel({
    this.id,
    this.plan,
    this.subscriptionPlan,
    this.isYearly,
    this.status,
    this.isActive,
    this.isFreePlan,
    this.isPaidSubscription,
    this.amountPaid,
    this.currencyCode,
    this.currencySymbol,
  });

  factory GetPublicSubscriptionCurrentModel.fromJson(Map<String, dynamic> json) => _$GetPublicSubscriptionCurrentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPublicSubscriptionCurrentModelToJson(this);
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

@JsonSerializable()
class Plan {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  CurrencySymbol? name;
  @JsonKey(name: "status")
  bool? status;
  @JsonKey(name: "is_free")
  bool? isFree;

  Plan({
    this.id,
    this.name,
    this.status,
    this.isFree,
  });

  factory Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);

  Map<String, dynamic> toJson() => _$PlanToJson(this);
}
