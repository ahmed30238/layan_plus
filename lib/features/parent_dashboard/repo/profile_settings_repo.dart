import 'dart:developer';

import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';
import 'package:layan_plus/features/parent_dashboard/model/profile_settings_model.dart';

class ProfileSettingsRepo {
  static Future<ProfileSettingsModel> getProfileSettings() async {
    var response = await NetworkCall().get(path: EndPoints.profileSettings);
    final data = response?.data;
    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = ProfileSettingsModel.fromJson(data);
    log('ProfileSettingsRepo: ${model.maxChildren}');
    return model;
  }
}
