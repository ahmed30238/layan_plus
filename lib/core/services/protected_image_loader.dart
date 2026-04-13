import 'dart:collection';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:layan_plus/core/utils/token_util.dart';

enum ImageLoadResult {
  success,
  subscriptionRequired,
  error,
}

class ImageLoadResponse {
  final ImageLoadResult result;
  final Uint8List? bytes;
  final String? errorMessage;

  const ImageLoadResponse({
    required this.result,
    this.bytes,
    this.errorMessage,
  });

  bool get isSuccess => result == ImageLoadResult.success;
  bool get isSubscriptionRequired => result == ImageLoadResult.subscriptionRequired;
  bool get isError => result == ImageLoadResult.error;
}

class ProtectedImageLoader {
  static final ProtectedImageLoader _instance = ProtectedImageLoader._();
  factory ProtectedImageLoader() => _instance;

  final Dio _dio;
  final int _maxCacheSize;
  final LinkedHashMap<String, ImageLoadResponse> _cache;

  ProtectedImageLoader._()
      : _dio = Dio(),
        _maxCacheSize = 50,
        _cache = LinkedHashMap<String, ImageLoadResponse>() {
    _configureDio();
  }

  void _configureDio() {
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
  }

  Future<ImageLoadResponse> loadImage(String url) async {
    if (url.isEmpty) {
      return const ImageLoadResponse(
        result: ImageLoadResult.error,
        errorMessage: 'Invalid URL',
      );
    }

    final cached = _getFromCache(url);
    if (cached != null) {
      return cached;
    }

    try {
      final token = TokenUtil.getTokenFromMemory();
      
      final response = await _dio.get<List<int>>(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'image/*',
          },
          responseType: ResponseType.bytes,
        ),
      );

      if (response.statusCode == 200) {
        final bytes = Uint8List.fromList(response.data!);
        final cachedResponse = ImageLoadResponse(
          result: ImageLoadResult.success,
          bytes: bytes,
        );
        _addToCache(url, cachedResponse);
        return cachedResponse;
      } else if (response.statusCode == 403) {
        final cachedResponse = const ImageLoadResponse(
          result: ImageLoadResult.subscriptionRequired,
          errorMessage: 'Subscription required to access this content',
        );
        _addToCache(url, cachedResponse);
        return cachedResponse;
      } else {
        return ImageLoadResponse(
          result: ImageLoadResult.error,
          errorMessage: 'Failed to load image: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        final cachedResponse = const ImageLoadResponse(
          result: ImageLoadResult.subscriptionRequired,
          errorMessage: 'Subscription required to access this content',
        );
        _addToCache(url, cachedResponse);
        return cachedResponse;
      }
      
      return ImageLoadResponse(
        result: ImageLoadResult.error,
        errorMessage: e.message ?? 'Network error occurred',
      );
    } catch (e) {
      return ImageLoadResponse(
        result: ImageLoadResult.error,
        errorMessage: 'Unexpected error: $e',
      );
    }
  }

  Future<void> preloadImages(List<String> urls) async {
    for (final url in urls) {
      if (!_cache.containsKey(url) && url.isNotEmpty) {
        try {
          await loadImage(url);
        } catch (_) {}
      }
    }
  }

  ImageLoadResponse? _getFromCache(String url) {
    if (_cache.containsKey(url)) {
      final value = _cache.remove(url)!;
      _cache[url] = value;
      return value;
    }
    return null;
  }

  void _addToCache(String url, ImageLoadResponse response) {
    if (_cache.length >= _maxCacheSize && _cache.isNotEmpty) {
      _cache.remove(_cache.keys.first);
    }
    _cache[url] = response;
  }

  void clearCache() {
    _cache.clear();
  }

  void clearCacheForUrl(String url) {
    _cache.remove(url);
  }

  bool hasCache(String url) => _cache.containsKey(url);

  ImageLoadResponse? getCached(String url) => _cache[url];

  int get cacheSize => _cache.length;
}
