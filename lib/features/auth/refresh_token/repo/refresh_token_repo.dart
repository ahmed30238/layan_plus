// refresh_token_repo.dart

import 'dart:developer';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/refresh_token_model.dart';

class RefreshTokenRepo {
  static Future<RefreshTokenModel> refreshToken({
    required String refreshToken,
  }) async {
    final map = {"refresh": refreshToken};

    final response = await NetworkCall().post(
      path: EndPoints.refreshToken,
      data: map,
    );

    log('RefreshToken payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = RefreshTokenModel.fromJson(data);
    log('RefreshToken response message: ${model.message}');
    return model;
  }
}