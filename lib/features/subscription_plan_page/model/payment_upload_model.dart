// To parse this JSON data, do
//
//     final paymentUploadModel = paymentUploadModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'payment_upload_model.g.dart';

PaymentUploadModel paymentUploadModelFromJson(String str) => PaymentUploadModel.fromJson(json.decode(str));

String paymentUploadModelToJson(PaymentUploadModel data) => json.encode(data.toJson());

@JsonSerializable()
class PaymentUploadModel {
  @JsonKey(name: "plan")
  int? plan;
  @JsonKey(name: "is_yearly")
  bool? isYearly;
  @JsonKey(name: "payment_receipt")
  String? paymentReceipt;

  PaymentUploadModel({
    this.plan,
    this.isYearly,
    this.paymentReceipt,
  });

  factory PaymentUploadModel.fromJson(Map<String, dynamic> json) => _$PaymentUploadModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentUploadModelToJson(this);
}
