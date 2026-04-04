import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/update_profile_settings_model.dart';

class UpdateProfileSettingsRepo {
  static Future<UpdateProfileSettingsModel> updateProfileSettings({
    required String language,
    required bool notificationsEnabled,
  }) async {
    final map = {
      "language": language,
      "notifications_enabled": notificationsEnabled,
    };

    final response = await NetworkCall().put(
      path: EndPoints.updateProfileSettings,
      data: map,
    );

    log('UpdateProfileSettings payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = UpdateProfileSettingsModel.fromJson(data);
    log('UpdateProfileSettings maxChildren: ${model.maxChildren}');
    return model;
  }
}
