import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../core/enums/storage_enum.dart';
import '../../../../core/utils/token_util.dart';
import '../model/login_model.dart';
import '../repo/login_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  final TextEditingController identifierController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
        final msg = responseData['message'] ??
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