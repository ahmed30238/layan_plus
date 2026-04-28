import 'dart:developer';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/network_call.dart';
import '../adventures_models/get_adventures_retrieve_model.dart';

class AdventuresRetrieveRepo {
  static Future<GetAdventuresRetrieveModel> getAdventureRetrieve({
    required int adventureId,
  }) async {
    final response = await NetworkCall().get(
      path: EndPoints.getAdventureRetrieve(adventureId: adventureId),
    );

    log('AdventureRetrieve response: ${response?.data}');

    final data = response?.data;

    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid response format: $data');
    }

    final model = GetAdventuresRetrieveModel.fromJson(data);
    log('AdventureRetrieve id: ${model.id}');
    return model;
  }
}
