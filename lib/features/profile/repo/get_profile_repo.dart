import 'dart:developer';

import '../../../../../core/network/end_points.dart';
import '../../../../../core/network/network_call.dart';
import '../model/get_profile_model.dart';

class GetProfileRepo {
  static Future<GetProfileModel> getProfile() async {
    final response = await NetworkCall().get(
      path: EndPoints.getProfile,
    );

    log('GetProfile response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetProfileModel.fromJson(data);
    log('GetProfile email: ${model.email}');
    return model;
  }
}