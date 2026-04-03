import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../models/get_stories_featured/get_stories_featured_model.dart';

class StoriesFeaturedRepo {
  static Future<List<GetStoriesFeaturedModel>> getStoriesFeatured() async {
    final response = await NetworkCall().get(
      path: EndPoints.getStoriesFeatured,
    );

    log('StoriesFeatured response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) =>
              GetStoriesFeaturedModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    log('StoriesFeatured count: ${model.length}');
    return model;
  }
}
