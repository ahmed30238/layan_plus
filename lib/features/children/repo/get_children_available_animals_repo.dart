import 'dart:developer';

import 'package:layan_plus/features/children/model/get_children_available_animals_model.dart';
import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';

class GetChildrenAvailableAnimalsRepo {
  static Future<List<GetChildrenAvailableAnimalsModel>>
  getAvailableAnimals() async {
    final response = await NetworkCall().get(
      path: EndPoints.getChildrenAvailableAnimals,
    );

    log('GetChildrenAvailableAnimalsRepo response: ${response?.data}');

    final data = response?.data;

    if (data == null) {
      throw Exception('Invalid response format: $data');
    }

    final models = getChildrenAvailableAnimalsModelFromJson(data.toString());
    return models;
  }
}
