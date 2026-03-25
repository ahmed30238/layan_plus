import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'api_constances.dart';

class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration initialDelay;
  final Duration maxDelay;

  RetryInterceptor({
    required this.dio,
    this.maxRetries = NetworkConfig.maxRetries,
    this.initialDelay = NetworkConfig.retryInitialDelay,
    this.maxDelay = NetworkConfig.retryMaxDelay,
  });

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final req = err.requestOptions;
    final method = req.method;
    final path = req.uri.toString();
    final attempt = req.extra['retry_attempt'] ?? 0;

    if (!_shouldRetry(err)) {
      log(
        '❌ NO RETRY | [$method] $path\n'
        'Reason: ${err.type}\n'
        'Message: ${err.message}',
      );
      return handler.next(err);
    }

    if (attempt >= maxRetries) {
      log(
        '🚫 MAX RETRIES REACHED | [$method] $path\n'
        'Attempts: $attempt/$maxRetries\n'
        'Last error: ${err.message}',
      );
      return handler.next(err);
    }

    final delay = _calculateDelay(attempt);

    log(
      '🔄 RETRYING | [$method] $path\n'
      'Attempt: ${attempt + 1}/$maxRetries\n'
      'Delay: ${delay.inMilliseconds} ms\n'
      'Error Type: ${err.type}',
    );

    await Future.delayed(delay);

    req.extra['retry_attempt'] = attempt + 1;

    try {
      log('📤 SENDING AGAIN | [$method] $path');

      final response = await dio.fetch(req);

      log(
        '✅ SUCCESS AFTER RETRY | [$method] $path\n'
        'Attempt: ${attempt + 1}\n'
        'Status: ${response.statusCode}',
      );

      return handler.resolve(response);
    } on DioException catch (e) {
      log(
        '⚠️ RETRY FAILED | [$method] $path\n'
        'Attempt: ${attempt + 1}\n'
        'Error: ${e.message}',
      );
      return super.onError(e, handler);
    }
  }

  bool _shouldRetry(DioException err) {
    if (err.type == DioExceptionType.cancel) return false;

    if (err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionTimeout) {
      return true;
    }

    if (err.type == DioExceptionType.connectionError) return true;

    if (err.error is SocketException) return true;

    if (err.response != null) {
      final statusCode = err.response?.statusCode ?? 0;

      if (statusCode >= 500 && statusCode < 600) return true;
      if (statusCode == 429) return true;
      if (statusCode == 401) return false;
    }

    return false;
  }

  Duration _calculateDelay(int attempt) {
    final exponentialDelay = initialDelay * (1 << attempt);
    return exponentialDelay > maxDelay ? maxDelay : exponentialDelay;
  }
}
