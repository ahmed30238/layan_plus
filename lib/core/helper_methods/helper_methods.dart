import 'package:dio/dio.dart';

String parseDioError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
      return 'انتهت مهلة الاتصال، تحقق من الإنترنت';
    case DioExceptionType.connectionError:
      return 'تعذر الاتصال بالخادم، تحقق من الإنترنت';
    case DioExceptionType.badResponse:
      final statusCode = e.response?.statusCode;
      if (statusCode == 401) return 'غير مصرح، يرجى تسجيل الدخول مجدداً';
      if (statusCode == 403) return 'ليس لديك صلاحية';
      if (statusCode == 404) return 'البيانات غير موجودة';
      if (statusCode != null && statusCode >= 500) {
        return 'خطأ في الخادم، حاول لاحقاً';
      }
      return 'حدث خطأ في الاستجابة';
    default:
      return 'حدث خطأ غير متوقع، حاول مجدداً';
  }
}
