import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';

class DeleteChildRepo {
  static Future<void> deleteChild(String childId) async {
    Response? response;
    try {
      response = await NetworkCall().delete(
        path: EndPoints.deleteChildren(childrenId: int.parse(childId)),
      );

      log('DeleteChildRepo response status: ${response?.statusCode}');

      if (response?.statusCode == 204) {
        return;
      } else {
        throw Exception('Failed to delete child: ${response?.statusCode}');
      }
    } on DioException catch (e) {
      log('DeleteChildRepo DioException: ${e.message}');
      if (e.response?.statusCode == 204) {
        return;
      }
      // Handle 403 specifically - extract message from backend
      if (e.response?.statusCode == 403) {
        final detail = e.response?.data is Map
            ? (e.response?.data as Map)['detail']
            : e.response?.data?['detail'];
        final message = detail?.toString() ?? 'غير مسموح بالحذف';
        throw Exception(message);
      }
      rethrow;
    } catch (e) {
      log('DeleteChildRepo error: $e');
      rethrow;
    }
  }
}
