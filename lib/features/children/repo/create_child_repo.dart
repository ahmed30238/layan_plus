import 'dart:convert';
import 'dart:developer';

import 'package:layan_plus/features/children/model/create_child_model.dart';
import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';

class CreateChildRepo {
  static Future<CreateChildModel> createChild(Map<String, dynamic> body) async {
    final response = await NetworkCall().post(
      path: EndPoints.createChild,
      data: body,
    );

    log('CreateChildRepo response: ${response?.data}');

    final data = response?.data;

    if (data == null) {
      throw Exception('Invalid response format: $data');
    }

    log('Raw response: $data');

    if (data is Map<String, dynamic>) {
      return CreateChildModel.fromJson(data);
    }

    if (data is String) {
      try {
        return CreateChildModel.fromJson(
          json.decode(data) as Map<String, dynamic>,
        );
      } catch (_) {
        throw Exception('Invalid JSON response from server');
      }
    }

    throw Exception('Unexpected response type: ${data.runtimeType}');
  }
}
