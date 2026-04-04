import 'dart:developer';

import 'package:layan_plus/features/profile/model/get_public_profile_model.dart';

import '../../../../../core/network/end_points.dart';
import '../../../../../core/network/network_call.dart';

class GetPublicProfileRepo {
  static Future<GetPublicProfileModel> getProfile() async {
    final response = await NetworkCall().get(
      path: EndPoints.getPublicProfile,
    );

    log('GetPublicProfileRepo response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetPublicProfileModel.fromJson(data);
    log('GetPublicProfileRepo email: ${model.email}');
    return model;
  }
}