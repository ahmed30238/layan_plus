import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/repo/get_subscription_status_repo.dart';
import 'package:layan_plus/features/parent_dashboard/repo/get_subscription_usage.dart';
import 'package:layan_plus/features/parent_dashboard/model/get_subscription_status_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/get_subscription_usage_model.dart';
import 'package:layan_plus/core/helper_methods/helper_methods.dart';
import 'dart:developer';
import 'package:dio/dio.dart';

abstract class SubscriptionState {}

class SubscriptionInitial extends SubscriptionState {}

class SubscriptionLoading extends SubscriptionState {}

class SubscriptionLoaded extends SubscriptionState {
  final GetSubscriptionStatusModel? status;
  final GetSubscriptionUsageModel? usage;

  SubscriptionLoaded({this.status, this.usage});
}

class SubscriptionError extends SubscriptionState {
  final String message;
  SubscriptionError(this.message);
}

class SubscriptionCubit extends Cubit<SubscriptionState> {
  GetSubscriptionStatusModel? _status;
  GetSubscriptionUsageModel? _usage;

  GetSubscriptionStatusModel? get status => _status;
  GetSubscriptionUsageModel? get usage => _usage;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  SubscriptionCubit() : super(SubscriptionInitial());

  Future<void> loadSubscriptionData() async {
    emit(SubscriptionLoading());
    try {
      _status = await GetSubscriptionStatusRepo.getSubscriptionStatus();
      _usage = await GetSubscriptionUsageRepo.getSubscriptionUsage();
      emit(SubscriptionLoaded(status: _status, usage: _usage));
    } on DioException catch (e) {
      _errorMessage = parseDioError(e);
      emit(
        SubscriptionError(_errorMessage ?? 'Failed to load subscription data'),
      );
    } catch (e, stack) {
      log(
        'Unexpected error during loadSubscriptionData',
        error: e,
        stackTrace: stack,
      );
      emit(SubscriptionError('حدث خطأ غير متوقع'));
    }
  }

  Future<void> refresh() async {
    await loadSubscriptionData();
  }
}
