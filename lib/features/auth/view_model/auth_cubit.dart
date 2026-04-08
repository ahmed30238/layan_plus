import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/utils/token_util.dart';

enum AuthStatus { initial, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  
  const AuthState({this.status = AuthStatus.initial});
  
  bool get isAuthenticated => status == AuthStatus.authenticated;
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  Future<void> checkAuthStatus() async {
    await UserData().load();
    final isLoggedIn = UserData().isLoggedIn;
    
    if (isLoggedIn) {
      emit(const AuthState(status: AuthStatus.authenticated));
    } else {
      emit(const AuthState(status: AuthStatus.unauthenticated));
    }
  }

  UserData get userData => UserData();
  String? get userName => UserData().userName;
  String? get userAvatar => UserData().userAvatar;
  bool get isLoggedIn => UserData().isLoggedIn;

  Future<void> logout() async {
    await UserData().logout();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}