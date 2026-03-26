import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/token_util.dart';
import '../model/refresh_token_model.dart';
import '../repo/refresh_token_repo.dart';

part 'refresh_token_state.dart';

class RefreshTokenCubit extends Cubit<RefreshTokenState> {
  RefreshTokenCubit() : super(RefreshTokenInitialState());

  RefreshTokenModel? refreshTokenData;
  String errorMessage = '';

  Future<void> refreshToken() async {
    emit(RefreshTokenLoadingState());

    try {
      final storedRefresh = TokenUtil.getRefreshTokenFromMemory();

      if (storedRefresh.isEmpty) {
        errorMessage = 'لا يوجد refresh token محفوظ';
        emit(RefreshTokenErrorState());
        return;
      }

      final data = await RefreshTokenRepo.refreshToken(
        refreshToken: storedRefresh,
      );

      refreshTokenData = data;
      await _persistNewTokens();
      emit(RefreshTokenSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during refresh token', error: e, stackTrace: stack);
      errorMessage = _parseDioError(e);
      emit(RefreshTokenErrorState());
    } catch (e, stack) {
      log('Unexpected error during refresh token', error: e, stackTrace: stack);
      errorMessage = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(RefreshTokenErrorState());
    }
  }

  Future<void> _persistNewTokens() async {
    if (refreshTokenData?.access != null) {
      await TokenUtil.saveToken(refreshTokenData!.access!);
    }
    if (refreshTokenData?.refresh != null) {
      await TokenUtil.saveRefreshToken(refreshTokenData!.refresh!);
    }
    log('Tokens updated — message: ${refreshTokenData?.message}');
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
      return 'انتهت الجلسة، يرجى تسجيل الدخول مجدداً';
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
