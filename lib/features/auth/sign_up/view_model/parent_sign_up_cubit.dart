import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/network/connectivity_cubit.dart';
import 'package:layan_plus/core/network/connectivity_state.dart';
import 'package:layan_plus/features/auth/sign_up/view_model/parent_sign_up_state.dart';
import '../model/parent_sign_up_model.dart';
import '../repo/parent_sign_up_repo.dart';

class ParentSignUpCubit extends Cubit<ParentSignUpState> {
  ParentSignUpCubit() : super(ParentSignUpInitialState());

  static ParentSignUpCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmController =
      TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isPasswordConfirmVisible = false;
  ParentSignUpModel? registerData;
  String errorMessage = '';

  @override
  Future<void> close() {
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    passwordConfirmController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    return super.close();
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(ChangePasswordVisibilityState());
  }

  void togglePasswordConfirmVisibility() {
    isPasswordConfirmVisible = !isPasswordConfirmVisible;
    emit(ChangePasswordConfirmVisibilityState());
  }

  Future<void> registerUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    final connectivityCubit = context.read<ConnectivityCubit>();
    if (connectivityCubit.state is ConnectivityDisconnected) {
      final loc = _getAppLocalizations(context);
      errorMessage = loc?.noInternet ?? 'No internet connection';
      emit(ParentSignUpErrorState(message: errorMessage));
      return;
    }

    FocusScope.of(context).unfocus();
    emit(ParentSignUpLoadingState());

    try {
      final data = await ParentSignUpRepo.parentSignUp(
        email: emailController.text.trim(),
        username: usernameController.text.trim(),
        password: passwordController.text,
        passwordConfirm: passwordConfirmController.text,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
      );
      registerData = data;
      emit(ParentSignUpSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during register', error: e, stackTrace: stack);
      errorMessage = _parseDioError(e);
      emit(ParentSignUpErrorState(message: errorMessage));
    } catch (e, stack) {
      log('Unexpected error during register', error: e, stackTrace: stack);
      final loc = _getAppLocalizations(context);
      errorMessage = loc?.unexpectedError ?? 'An unexpected error occurred';
      emit(ParentSignUpErrorState(message: errorMessage));
    }
  }

  AppLocalizations? _getAppLocalizations(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  String _parseDioError(DioException e) {
    final statusCode = e.response?.statusCode;
    final responseData = e.response?.data;

    log('DioError [$statusCode]: $responseData');

    if (statusCode == 400) {
      if (responseData is Map) {
        final msg =
            responseData['message'] ??
            responseData['detail'] ??
            responseData['non_field_errors'];
        if (msg != null) {
          return msg is List ? msg.first.toString() : msg.toString();
        }
      }
      return 'تحقق من البيانات المدخلة';
    }

    if (statusCode == 409) return 'المستخدم موجود بالفعل';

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
