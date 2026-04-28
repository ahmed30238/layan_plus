import 'dart:developer';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../model/switch_to_child_model.dart';

class SwitchToChildRepo {
  static Future<SwitchToChildModel> switchToChild({
    required int childId,
  }) async {
    final map = {"child_id": childId};

    final response = await NetworkCall().post(
      path: EndPoints.switchToChild,
      data: map,
    );

    log('SwitchToChild payload: $map');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = SwitchToChildModel.fromJson(data);
    log('SwitchToChild response: ${model.message}');
    return model;
  }
}
