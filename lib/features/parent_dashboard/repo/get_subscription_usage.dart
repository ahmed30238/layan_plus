import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/get_subscription_usage_model.dart';

class GetSubscriptionUsageRepo {
  static Future<GetSubscriptionUsageModel> getSubscriptionUsage() async {
    final response = await NetworkCall().get(
      path: EndPoints.subscriptionUsage,
    );

    log('GetSubscriptionUsage response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetSubscriptionUsageModel.fromJson(data);
    log('GetSubscriptionUsage childrenCount: ${model.childrenCount}');
    return model;
  }
}