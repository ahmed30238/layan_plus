import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:layan_plus/features/auth/switch_to_child/view_model/switch_to_child_state.dart';
import '../../../../core/enums/storage_enum.dart';
import '../../../../core/utils/token_util.dart';
import '../model/switch_to_child_model.dart';
import '../repo/switch_to_child_repo.dart';

class SwitchToChildCubit extends Cubit<SwitchToChildState> {
  SwitchToChildCubit() : super(SwitchToChildInitialState());

  static SwitchToChildCubit get(BuildContext context) =>
      BlocProvider.of(context);

  SwitchToChildModel? switchToChildData;
  String errorMessage = '';

  Future<void> switchToChild({required int childId}) async {
    emit(SwitchToChildLoadingState());

    try {
      final data = await SwitchToChildRepo.switchToChild(childId: childId);
      switchToChildData = data;
      await _persistSession();
      emit(SwitchToChildSuccessState());
    } on DioException catch (e, stack) {
      log('DioException during switch profile', error: e, stackTrace: stack);
      errorMessage = _parseDioError(e);
      emit(SwitchToChildErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during switch profile',
        error: e,
        stackTrace: stack,
      );
      errorMessage = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(SwitchToChildErrorState());
    }
  }

  Future<void> _persistSession() async {
    // حفظ الـ tokens الجديدة
    if (switchToChildData?.access != null) {
      await TokenUtil.saveToken(switchToChildData!.access!);
    }
    if (switchToChildData?.refresh != null) {
      await TokenUtil.saveRefreshToken(switchToChildData!.refresh!);
    }

    // حفظ الـ model كامل
    await GetStorage().write(
      StorageEnum.switchToChildModel.name,
      jsonEncode(switchToChildData?.toJson()),
    );

    log('SwitchToChild persisted — child: ${switchToChildData?.child?.name}');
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
      return 'حدث خطأ في تبديل الملف الشخصي';
    }

    if (statusCode == 404) return 'الملف الشخصي غير موجود';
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
