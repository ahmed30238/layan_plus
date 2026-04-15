import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/payment_upload_model.dart';

class PaymentUploadRepo {
  static Future<PaymentUploadModel> uploadPayment({
    required int plan,
    required String currencyCode,
    required double amount,
    required String paymentPath,
  }) async {
    final formData = FormData.fromMap({
      'plan': plan,
      'currency_code': currencyCode,
      'amount': amount,
      'payment_receipt': await MultipartFile.fromFile(paymentPath),
    });

    final response = await NetworkCall().post(
      path: EndPoints.paymentUpload,
      data: formData,
    );

    log('uploadPayment response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = PaymentUploadModel.fromJson(data);
    log('uploadPayment id: ${model.plan}');
    return model;
  }
}
