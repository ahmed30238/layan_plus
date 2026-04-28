import 'package:get_storage/get_storage.dart';

class CacheHelper {
  static final GetStorage _storage = GetStorage();

  // Keys
  static const String _isFirstTimeKey = 'isFirstTime';

  // Initialize GetStorage
  static Future<void> init() async {
    await GetStorage.init();
  }

  // Check if it's the first time the user opens the app
  static bool get isFirstTime {
    return _storage.read(_isFirstTimeKey) ?? true;
  }

  // Mark that the user has completed onboarding
  static Future<void> setOnboardingCompleted() async {
    await _storage.write(_isFirstTimeKey, false);
  }

  // Clear all cache (for testing purposes)
  static Future<void> clearCache() async {
    await _storage.erase();
  }
}
