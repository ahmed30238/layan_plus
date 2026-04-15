// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_upload_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentUploadModel _$PaymentUploadModelFromJson(Map<String, dynamic> json) =>
    PaymentUploadModel(
      plan: (json['plan'] as num?)?.toInt(),
      isYearly: json['is_yearly'] as bool?,
      paymentReceipt: json['payment_receipt'] as String?,
    );

Map<String, dynamic> _$PaymentUploadModelToJson(PaymentUploadModel instance) =>
    <String, dynamic>{
      'plan': instance.plan,
      'is_yearly': instance.isYearly,
      'payment_receipt': instance.paymentReceipt,
    };
