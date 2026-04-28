import 'dart:developer';

import '../../../../../core/network/end_points.dart';
import '../../../../../core/network/network_call.dart';
import '../../parent_dashboard/model/get_subscription_status_model.dart';

class GetPublicSubscriptionStatusRepo {
  static Future<GetSubscriptionStatusModel> getSubscriptionStatus() async {
    final response = await NetworkCall().get(
      path: EndPoints.getPublicSubscriptionStatus,
    );

    log('GetPublicSubscriptionStatusRepo response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetSubscriptionStatusModel.fromJson(data);
    log('GetPublicSubscriptionStatusRepo email: ${model.isSubscribed}');
    return model;
  }
}
