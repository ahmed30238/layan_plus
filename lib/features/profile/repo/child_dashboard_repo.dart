import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';
import 'package:layan_plus/features/profile/model/child_dash_board_model.dart';

class ChildDashboardRepo {
  static Future<ChildDashBoardModel> getChildDashboard() async {
    try {
      final response = await NetworkCall().get(
        path: EndPoints.childDashBoard,
      );

      log('ChildDashboard response: ${response?.data}');

      final data = response?.data;

      if (data == null || data is! Map<String, dynamic>) {
        throw Exception('Invalid response format: $data');
      }

      final model = ChildDashBoardModel.fromJson(data);
      log('ChildDashboard loaded: ${model.displayName}');
      return model;
    } on DioException catch (e, stack) {
      log('DioException in getChildDashboard', error: e, stackTrace: stack);
      rethrow;
    } catch (e, stack) {
      log('Unexpected error in getChildDashboard', error: e, stackTrace: stack);
      rethrow;
    }
  }
}