import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/get_current_subscription_model.dart';

class CurrentSubscriptionRepo {
  static Future<GetCurrentSubscriptionModel> getCurrentSubscription() async {
    final response = await NetworkCall().get(
      path: EndPoints.getCurrentSubscription,
    );

    log('isActive?: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetCurrentSubscriptionModel.fromJson(data);
    log('isActive? ${model.isActive}');
    return model;
  }
}
