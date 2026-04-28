import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/get_subscription_status_model.dart';

class GetSubscriptionStatusRepo {
  static Future<GetSubscriptionStatusModel> getSubscriptionStatus() async {
    final response = await NetworkCall().get(
      path: EndPoints.subscriptionStatus,
    );

    log('GetSubscriptionStatus response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetSubscriptionStatusModel.fromJson(data);
    log('GetSubscriptionStatus isSubscribed: ${model.isSubscribed}');
    return model;
  }
}
