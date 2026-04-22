import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../core/enums/storage_enum.dart';
import '../../../../core/utils/token_util.dart';
import '../../model/auth_result.dart';
import '../model/login_model.dart';
import '../repo/login_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  final TextEditingController identifierController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool isPasswordVisible = false;
  ParentLoginModel? loginData;
  String errorMessage = '';

  @override
  Future<void> close() {
    identifierController.dispose();
    passwordController.dispose();
    return super.close();
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(ChangePasswordVisibilityState());
  }

  Future<void> loginUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    emit(LoginLoadingState(method: LoginMethod.email));

    try {
      final responseData = await LoginRepo.loginUser(
        identifier: identifierController.text.trim(),
        password: passwordController.text,
      );

      if (responseData.toJson().isEmpty) {
        errorMessage = 'حدث خطأ غير متوقع';
        emit(LoginErrorState(message: errorMessage));
        return;
      }

      final result = AuthResult.fromApiResponse(responseData.toJson());
      await _handleAuthResult(result);
    } on DioException catch (e, stack) {
      log('DioException during login', error: e, stackTrace: stack);
      final result = AuthResult.fromApiResponse(e.response?.data);
      if (result.status == AuthStatus.invalidCredentials) {
        errorMessage =
            result.message ?? 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      } else {
        errorMessage = result.message ?? _parseDioError(e);
      }
      emit(LoginErrorState(message: errorMessage, authStatus: result.status));
    } catch (e, stack) {
      log('Unexpected error during login', error: e, stackTrace: stack);
      errorMessage = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(LoginErrorState(message: errorMessage));
    }
  }

  Future<void> _handleAuthResult(AuthResult result) async {
    switch (result.status) {
      case AuthStatus.success:
        if (result.loginData != null) {
          loginData = result.loginData;
          await _persistSession();
          emit(LoginSuccessState(loginData: loginData));
        } else {
          emit(LoginErrorState(message: 'بيانات تسجيل الدخول غير صالحة'));
        }
        break;

      case AuthStatus.requiresAdditionalStep:
        emit(
          LoginRequiresStepState(
            stepType: result.nextStep,
            stepData: result.nextStepData,
            verificationType: result.verificationType,
            childId: result.childId,
          ),
        );
        break;

      case AuthStatus.invalidCredentials:
        emit(
          LoginErrorState(
            message:
                result.message ?? 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
            authStatus: AuthStatus.invalidCredentials,
          ),
        );
        break;

      case AuthStatus.error:
        emit(
          LoginErrorState(
            message: result.message ?? 'حدث خطأ غير متوقع',
            authStatus: AuthStatus.error,
          ),
        );
        break;
    }
  }

  Future<void> _persistSession() async {
    await TokenUtil.saveToken(loginData?.access ?? '');
    await GetStorage().write(
      StorageEnum.loginModel.name,
      jsonEncode(loginData?.toJson()),
    );
    log('Session persisted — user id: ${loginData?.user?.id}');
  }

  Future<void> loginWithGoogle() async {
    emit(LoginLoadingState(method: LoginMethod.google));

    try {
      // Trigger Google Sign-In flow
      final GoogleSignInAccount? googleAccount = await GoogleSignIn.instance
          .authenticate();

      if (googleAccount == null) {
        // User canceled the sign-in
        emit(LoginInitialState());
        return;
      }

      // Authenticate and get tokens
      final GoogleSignInAuthentication googleAuth =
          googleAccount.authentication;

      final String? idToken = googleAuth.idToken;
      if (idToken == null) {
        errorMessage = 'فشل الحصول على بيانات Google';
        emit(LoginErrorState(message: errorMessage));
        return;
      }

      // Send token to backend
      final data = await LoginRepo.loginWithGoogle(googleIdToken: idToken);
      loginData = data;

      await _handleAuthResult(AuthResult.fromApiResponse(data.toJson()));
    } on GoogleSignInException catch (e) {
      log('GoogleSignInException', error: e);
      if (e.code == GoogleSignInExceptionCode.canceled) {
        emit(LoginInitialState());
      } else {
        errorMessage = 'فشل تسجيل الدخول بـ Google، حاول مجدداً';
        emit(LoginErrorState(message: errorMessage));
      }
    } on FirebaseAuthException catch (e, stack) {
      log('FirebaseAuthException', error: e, stackTrace: stack);
      errorMessage = _parseFirebaseError(e);
      emit(LoginErrorState(message: errorMessage));
    } on DioException catch (e, stack) {
      log('DioException during Google login', error: e, stackTrace: stack);
      final result = AuthResult.fromApiResponse(e.response?.data);
      errorMessage = result.message ?? _parseDioError(e);
      emit(LoginErrorState(message: errorMessage, authStatus: result.status));
    } catch (e, stack) {
      log('Unexpected Google error', error: e, stackTrace: stack);
      errorMessage = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(LoginErrorState(message: errorMessage));
    }
  }

  String _parseFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'account-exists-with-different-credential':
        return 'الحساب مرتبط بطريقة تسجيل دخول أخرى';
      case 'network-request-failed':
        return 'لا يوجد اتصال بالإنترنت';
      case 'user-disabled':
        return 'هذا الحساب موقوف';
      case 'operation-not-allowed':
        return 'تسجيل الدخول بـ Google غير مفعّل';
      default:
        return 'فشل تسجيل الدخول بـ Google، حاول مجدداً';
    }
  }

  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      GoogleSignIn.instance.disconnect(),
    ]);
    GetStorage().remove(StorageEnum.loginModel.name);
    await TokenUtil.clearToken();
    emit(LoginInitialState());
  }

  String _parseDioError(DioException e) {
    final statusCode = e.response?.statusCode;
    final responseData = e.response?.data;

    log('DioError [$statusCode]: $responseData');

    if (statusCode == 400 || statusCode == 401) {
      if (responseData is Map) {
        final msg =
            responseData['message'] ??
            responseData['detail'] ??
            responseData['non_field_errors'];
        if (msg != null) {
          return msg is List ? msg.first.toString() : msg.toString();
        }
      }
      return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
    }
    if (statusCode == 500) return 'خطأ في الخادم، حاول لاحقاً';
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'انتهت مهلة الاتصال، تحقق من الإنترنت';
    }
    if (e.type == DioExceptionType.connectionError) {
      return 'لا يوجد اتصال بالإنترنت';
    }
    return 'حدث خطأ، حاول مجدداً';
  }
}
