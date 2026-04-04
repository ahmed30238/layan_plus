import 'dart:developer';

import '../../../../../core/network/end_points.dart';
import '../../../../../core/network/network_call.dart';
import '../../parent_dashboard/model/profile_settings_model.dart';

class GetPublicProfileSettingsRepo {
  static Future<ProfileSettingsModel> getProfile() async {
    final response = await NetworkCall().get(
      path: EndPoints.getPublicProfileSettings,
    );

    log('GetPublicProfileSettingsRepo response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = ProfileSettingsModel.fromJson(data);
    log('GetPublicProfileSettingsRepo maxChildren: ${model.maxChildren}');
    return model;
  }
}
