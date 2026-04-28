import 'dart:developer';

import '../../../../../core/network/end_points.dart';
import '../../../../../core/network/network_call.dart';
import '../model/get_public_subscription_usage_model.dart';

class GetPublicSubscriptionUsageRepo {
  static Future<GetPublicSubscriptionUsageModel> getSubscriptionUsage() async {
    final response = await NetworkCall().get(
      path: EndPoints.getPublicSubscriptionUsage,
    );

    log('GetPublicSubscriptionUsageRepo response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetPublicSubscriptionUsageModel.fromJson(data);
    log('GetPublicSubscriptionUsageRepo email: ${model.canAddChild}');
    return model;
  }
}
