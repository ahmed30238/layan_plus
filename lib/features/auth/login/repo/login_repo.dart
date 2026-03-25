import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/login_model.dart';

class LoginRepo {
  static Future<ParentLoginModel> loginUser({
    required String identifier,
    required String password,
  }) async {
    final map = {"identifier": identifier, "password": password};

    final response = await NetworkCall().post(
      path: EndPoints.login,
      data: map,
    );

    log('Login payload: $map');

    // ✅ تحقق إن الـ response مش null وإن data من نوع Map
    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = ParentLoginModel.fromJson(data);
    log('Login response user: ${model.user?.firstName}');
    return model;
  }
}
