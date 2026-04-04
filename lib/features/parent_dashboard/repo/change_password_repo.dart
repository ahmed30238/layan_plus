import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/change_password_model.dart';

class ChangePasswordRepo {
  static Future<ChangePasswordModel> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirm,
  }) async {
    final map = {
      "old_password": oldPassword,
      "new_password": newPassword,
      "new_password_confirm": newPasswordConfirm,
    };

    final response = await NetworkCall().post(
      path: EndPoints.changePassword,
      data: map,
    );

    log('ChangePassword payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = ChangePasswordModel.fromJson(data);
    log('ChangePassword message: ${model.message}');
    return model;
  }
}
