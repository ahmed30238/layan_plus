import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/get_subscription_plans_list_model.dart';

class SubscriptionsPlansList {
  static Future<GetSubscriptionPlansListModel>
  getSubscriptionsPlansList() async {
    final response = await NetworkCall().get(
      path: EndPoints.getSubscriptionsPlansList,
    );

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetSubscriptionPlansListModel.fromJson(data);
    log('isActive? ${model.results?.first.isActive}');
    return model;
  }
}
