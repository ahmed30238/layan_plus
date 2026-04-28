import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/repo/change_password_repo.dart';
import 'package:layan_plus/features/parent_dashboard/model/change_password_model.dart';
import 'package:layan_plus/core/helper_methods/helper_methods.dart';
import 'dart:developer';
import 'package:dio/dio.dart';

abstract class SecurityState {}

class SecurityInitial extends SecurityState {}

class SecurityLoading extends SecurityState {}

class SecurityLoaded extends SecurityState {}

class SecuritySuccess extends SecurityState {
  final ChangePasswordModel? data;
  SecuritySuccess(this.data);
}

class SecurityError extends SecurityState {
  final String message;
  SecurityError(this.message);
}

class SecurityCubit extends Cubit<SecurityState> {
  ChangePasswordModel? _changePasswordModel;
  ChangePasswordModel? get changePasswordModel => _changePasswordModel;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  SecurityCubit() : super(SecurityInitial());

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required String newPasswordConfirm,
  }) async {
    emit(SecurityLoading());
    try {
      _changePasswordModel = await ChangePasswordRepo.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        newPasswordConfirm: newPasswordConfirm,
      );
      emit(SecuritySuccess(_changePasswordModel));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(SecurityError(_errorMessage ?? 'Failed to change password'));
    } catch (e, stack) {
      log(
        'Unexpected error during changePassword',
        error: e,
        stackTrace: stack,
      );
      emit(SecurityError('حدث خطأ غير متوقع'));
    }
  }

  void resetState() {
    emit(SecurityInitial());
  }
}
