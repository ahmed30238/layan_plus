// auth_interceptor.dart

import 'package:dio/dio.dart';
import '../utils/token_util.dart';
import '../../features/auth/refresh_token/repo/refresh_token_repo.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  AuthInterceptor(this.dio);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = TokenUtil.getTokenFromMemory();
    if (token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    if (err.response?.statusCode == 401) {
      try {
        final refreshToken = TokenUtil.getRefreshTokenFromMemory();

        if (refreshToken.isEmpty) {
          return handler.next(err);
        }

        // ✅ جيب access token جديد
        final newTokens = await RefreshTokenRepo.refreshToken(
          refreshToken: refreshToken,
        );

        // ✅ احفظهم
        await TokenUtil.saveToken(newTokens.access ?? '');
        await TokenUtil.saveRefreshToken(newTokens.refresh ?? '');

        // ✅ أعد الـ request الأصلي بالـ token الجديد
        final opts = err.requestOptions;
        opts.headers['Authorization'] = 'Bearer ${newTokens.access}';

        final response = await dio.fetch(opts);
        return handler.resolve(response);
      } catch (_) {
        // الـ refresh token انتهى — وده معناه logout
        await TokenUtil.clearToken();
        return handler.next(err);
      }
    }
    handler.next(err);
  }
}