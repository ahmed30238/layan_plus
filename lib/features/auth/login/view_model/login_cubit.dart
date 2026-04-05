import 'dart:async';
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
import '../model/login_model.dart';
import '../repo/login_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState()) {
    _listenToGoogleAuthEvents();
  }

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  final TextEditingController identifierController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  StreamSubscription<GoogleSignInAuthenticationEvent>? _googleAuthSub;

  bool isPasswordVisible = false;
  ParentLoginModel? loginData;
  String errorMessage = '';

  // ── Listen to Google auth stream ───────────────────────────────────
  Future<void> _processGoogleUser(GoogleSignInAccount user) async {
    try {
      // ✅ Step 1: جيب accessToken من Google
      final GoogleSignInClientAuthorization auth = await user
          .authorizationClient
          .authorizeScopes(const []);

      final String? accessToken = auth.accessToken;

      if (accessToken == null) {
        errorMessage = 'فشل الحصول على بيانات Google';
        emit(LoginErrorState());
        return;
      }

      // ✅ Step 2: Firebase sign-in بالـ accessToken بس
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: accessToken,
      );

      final UserCredential userCredential = await _firebaseAuth
          .signInWithCredential(credential);

      log('Firebase UID: ${userCredential.user?.uid}');

      // ✅ Step 3: جيب Firebase ID Token وابعته للـ backend
      // ده اللي بيتجدد كل ساعة وبيتحقق منه Firebase Admin SDK
      final String? firebaseIdToken = await userCredential.user?.getIdToken();

      if (firebaseIdToken == null) {
        errorMessage = 'فشل الحصول على Firebase token';
        emit(LoginErrorState());
        return;
      }

      log('Firebase ID Token: $firebaseIdToken');

      // ✅ Step 4: ابعت Firebase ID Token للـ backend
      final data = await LoginRepo.loginWithGoogle(
        googleIdToken: firebaseIdToken,
      );
      loginData = data;
      await _handleLoginSuccess();
    } on FirebaseAuthException catch (e, stack) {
      log('FirebaseAuthException', error: e, stackTrace: stack);
      errorMessage = _parseFirebaseError(e);
      emit(LoginErrorState());
    } on DioException catch (e, stack) {
      log('DioException', error: e, stackTrace: stack);
      errorMessage = _parseDioError(e);
      emit(LoginErrorState());
    } catch (e, stack) {
      log('Error in _processGoogleUser', error: e, stackTrace: stack);
      errorMessage = 'حدث خطأ أثناء تسجيل الدخول';
      emit(LoginErrorState());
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

  void _listenToGoogleAuthEvents() {
    _googleAuthSub = GoogleSignIn.instance.authenticationEvents.listen(
      _onGoogleAuthEvent,
    )..onError(_onGoogleAuthError);
  }

  /// بييجي هنا بعد ما authenticate() تنجح أو يعمل silent sign-in
  Future<void> _onGoogleAuthEvent(GoogleSignInAuthenticationEvent event) async {
    final GoogleSignInAccount? user = switch (event) {
      GoogleSignInAuthenticationEventSignIn() => event.user,
      GoogleSignInAuthenticationEventSignOut() => null,
    };

    if (user == null) return; // sign-out event

    // لو الـ state مش loading معناه إنه silent sign-in → ignore
    if (state is! LoginLoadingState) return;

    await _processGoogleUser(user);
  }

  void _onGoogleAuthError(Object e) {
    log('GoogleSignIn stream error', error: e);
    if (e is GoogleSignInException &&
        e.code == GoogleSignInExceptionCode.canceled) {
      emit(LoginInitialState());
      return;
    }
    errorMessage = 'فشل تسجيل الدخول بـ Google، حاول مجدداً';
    emit(LoginErrorState());
  }

  @override
  Future<void> close() {
    _googleAuthSub?.cancel();
    identifierController.dispose();
    passwordController.dispose();
    return super.close();
  }

  // ── Password login ─────────────────────────────────────────────────
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(ChangePasswordVisibilityState());
  }

  Future<void> loginUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    emit(LoginLoadingState());

    try {
      final data = await LoginRepo.loginUser(
        identifier: identifierController.text.trim(),
        password: passwordController.text,
      );
      loginData = data;
      await _handleLoginSuccess();
    } on DioException catch (e, stack) {
      log('DioException during login', error: e, stackTrace: stack);
      errorMessage = _parseDioError(e);
      emit(LoginErrorState());
    } catch (e, stack) {
      log('Unexpected error during login', error: e, stackTrace: stack);
      errorMessage = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(LoginErrorState());
    }
  }

  // ── Google Sign-In (v7) ────────────────────────────────────────────
  Future<void> loginWithGoogle() async {
    emit(LoginLoadingState());

    try {
      // ✅ v7: authenticate() بدل signIn()
      // النتيجة هتيجي عن طريق _onGoogleAuthEvent في الـ stream فوق
      await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        emit(LoginInitialState());
      } else {
        log('GoogleSignInException', error: e);
        errorMessage = 'فشل تسجيل الدخول بـ Google، حاول مجدداً';
        emit(LoginErrorState());
      }
    } catch (e, stack) {
      log('Unexpected Google error', error: e, stackTrace: stack);
      errorMessage = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(LoginErrorState());
    }
  }

  /// بيشتغل بعد ما نجيب الـ user من الـ stream
  // Future<void> _processGoogleUser(GoogleSignInAccount user) async {
  //   try {
  //     // ✅ v7: بنجيب الـ tokens من authorizationClient
  //     final GoogleSignInClientAuthorization? authorization = await user
  //         .authorizationClient
  //         .authorizationForScopes(
  //       // scopes فاضية كفيل بإنك تاخد idToken + accessToken
  //       // لو محتاج Google APIs زود هنا
  //       const [],
  //     );
  //
  //     final String? idToken = authorization?.accessToken;
  //     final String? accessToken = authorization?.accessToken;
  //
  //     log('idToken: $idToken');
  //     log('accessToken: $accessToken');
  //
  //     if (idToken == null) {
  //       final GoogleSignInClientAuthorization forced = await user
  //           .authorizationClient
  //           .authorizeScopes(const []);
  //
  //       if (forced.accessToken.isEmpty) {
  //         errorMessage = 'فشل الحصول على بيانات Google';
  //         emit(LoginErrorState());
  //         return;
  //       }
  //
  //       await _signInWithFirebaseAndBackend(
  //         idToken: forced.accessToken,
  //         accessToken: forced.accessToken,
  //       );
  //       return;
  //     }
  //
  //     await _signInWithFirebaseAndBackend(
  //       idToken: idToken,
  //       accessToken: accessToken,
  //     );
  //   } on GoogleSignInException catch (e) {
  //     log('GoogleSignInException in _processGoogleUser', error: e);
  //     errorMessage = 'فشل الحصول على صلاحيات Google';
  //     emit(LoginErrorState());
  //   } on DioException catch (e, stack) {
  //     log('DioException in _processGoogleUser', error: e, stackTrace: stack);
  //     errorMessage = _parseDioError(e);
  //     emit(LoginErrorState());
  //   } catch (e, stack) {
  //     log('Error in _processGoogleUser', error: e, stackTrace: stack);
  //     errorMessage = 'حدث خطأ أثناء تسجيل الدخول';
  //     emit(LoginErrorState());
  //   }
  // }

  Future<void> _signInWithFirebaseAndBackend({
    required String idToken,
    String? accessToken,
  }) async {
    // ── Firebase ──────────────────────────────────────────────────────
    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: idToken,
      accessToken: accessToken,
    );

    final UserCredential userCredential = await _firebaseAuth
        .signInWithCredential(credential);

    log('Firebase UID: ${userCredential.user?.uid}');
    log('Firebase Email: ${userCredential.user?.email}');

    // ── Backend ───────────────────────────────────────────────────────
    final data = await LoginRepo.loginWithGoogle(
      googleIdToken: accessToken ?? "",
    );
    loginData = data;
    await _handleLoginSuccess();
  }

  // ── Sign out ───────────────────────────────────────────────────────
  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      GoogleSignIn.instance.disconnect(), // ✅ v7: disconnect بدل signOut
    ]);
    GetStorage().remove(StorageEnum.loginModel.name);
    await TokenUtil.clearToken();
    emit(LoginInitialState());
  }

  // ── Shared helpers ─────────────────────────────────────────────────
  Future<void> _handleLoginSuccess() async {
    if (loginData?.access != null && loginData!.access!.isNotEmpty) {
      await _persistSession();
      emit(LoginSuccessState());
    } else {
      emit(LoginRequiresVerificationState());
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
