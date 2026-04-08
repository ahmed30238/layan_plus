import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:layan_plus/core/enums/storage_enum.dart';
import 'package:layan_plus/core/utils/token_util.dart';
import 'package:layan_plus/features/auth/login/model/login_model.dart';

class UserData {
  static final UserData _instance = UserData._internal();
  factory UserData() => _instance;
  UserData._internal();

  User? _user;
  
  User? get user => _user;
  String? get userName {
    final user = _user;
    if (user == null) return null;
    final name = '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim();
    return name.isNotEmpty ? name : user.username;
  }
  String? get userEmail => _user?.email;
  String? get userAvatar {
    final avatar = _user?.avatar;
    if (avatar == null) return null;
    return avatar.toString();
  }

  bool get isLoggedIn => TokenUtil.getTokenFromMemory().isNotEmpty;

  Future<void> load() async {
    await TokenUtil.loadTokenToMemory();
    if (TokenUtil.getTokenFromMemory().isNotEmpty) {
      _loadFromStorage();
    }
  }

  void _loadFromStorage() {
    final data = GetStorage().read(StorageEnum.loginModel.name);
    if (data != null && data.isNotEmpty) {
      try {
        final Map<String, dynamic> jsonData = data is String 
            ? jsonDecode(data) 
            : Map<String, dynamic>.from(data);
        final loginModel = ParentLoginModel.fromJson(jsonData);
        _user = loginModel.user;
      } catch (e) {
        _user = null;
      }
    }
  }

  Future<void> logout() async {
    await TokenUtil.clearToken();
    await GetStorage().remove(StorageEnum.loginModel.name);
    _user = null;
  }

  void refresh() {
    _loadFromStorage();
  }
}