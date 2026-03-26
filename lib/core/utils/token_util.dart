// token_util.dart — النسخة المكتملة

import 'package:get_storage/get_storage.dart';
import '../enums/storage_enum.dart';

class TokenUtil {
  static String _token = '';
  static String _refreshToken = '';

  static Future<void> loadTokenToMemory() async {
    final storage = GetStorage();
    _token = storage.hasData(TokenEnum.token.name)
        ? storage.read(TokenEnum.token.name)
        : '';
    _refreshToken = storage.hasData(TokenEnum.refreshToken.name)
        ? storage.read(TokenEnum.refreshToken.name)
        : '';
  }

  static String getTokenFromMemory() => _token;

  // ✅ الفانكشن الجديدة
  static String getRefreshTokenFromMemory() => _refreshToken;

  static Future<void> saveToken(String myToken) async {
    await GetStorage().write(TokenEnum.token.name, myToken);
    await loadTokenToMemory();
  }

  static Future<void> saveRefreshToken(String myRefreshToken) async {
    await GetStorage().write(TokenEnum.refreshToken.name, myRefreshToken);
    await loadTokenToMemory();
  }

  static Future<void> clearToken() async {
    await GetStorage().remove(StorageEnum.loginModel.name);
    await GetStorage().remove(TokenEnum.token.name);
    await GetStorage().remove(TokenEnum.refreshToken.name);
    await GetStorage().remove(StorageEnum.fcmToken.name);
    _token = '';
    _refreshToken = '';
  }
}

enum TokenEnum { token, refreshToken }