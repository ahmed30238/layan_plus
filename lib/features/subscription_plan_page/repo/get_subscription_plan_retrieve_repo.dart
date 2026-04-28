import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/get_subscription_plan_retrieve_model.dart';

class SubscriptionPlanRetrieveRepo {
  static Future<GetSubscriptionPlanRetrieveModel> getSubscriptionPlanRetrieve({
    required int planId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getSubscriptionsPlansRetrieve(planId: planId),
    );

    log('subscriptionRetrieve response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetSubscriptionPlanRetrieveModel.fromJson(data);
    log('subscriptionRetrieve id: ${model.id}');
    return model;
  }
}
