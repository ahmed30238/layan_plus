import 'dart:developer';

import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../adventures_models/get_adventures_stories_model.dart';

class AdventuresStoriesRepo {
  static Future<List<GetAdventuresStoriesModel>> getAdventureStories({
    required int adventureId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getAdventureStories(adventureId: adventureId),
    );

    log('AdventureStories response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! List) {
      throw Exception('Invalid response format: $data');
    }

    final model = data
        .map(
          (item) =>
              GetAdventuresStoriesModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    log('AdventureStories count: ${model.length}');
    return model;
  }
}
