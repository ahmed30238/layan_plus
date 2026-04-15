import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/helper_methods/helper_methods.dart';
import '../model/get_current_subscription_model.dart';
import '../model/get_subscription_plan_retrieve_model.dart';
import '../model/get_subscription_plans_list_model.dart';
import '../model/payment_upload_model.dart';
import '../repo/get_current_subscription_repo.dart';
import '../repo/get_subscription_plan_retrieve_repo.dart';
import '../repo/get_subscription_plans_list_repo.dart';
import '../repo/payment_upload_repo.dart';
import 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(SubscriptionInitial());

  // Get Current Subscription

  GetCurrentSubscriptionModel? currentSubscriptionModel;
  String? currentSubscriptionError;

  Future<void> getCurrentSubscription() async {
    emit(CurrentSubscriptionLoadingState());
    try {
      final data = await CurrentSubscriptionRepo.getCurrentSubscription();
      currentSubscriptionModel = data;
      emit(CurrentSubscriptionSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getCurrentSubscription',
        error: e,
        stackTrace: stack,
      );
      currentSubscriptionError = parseDioError(e);
      emit(CurrentSubscriptionErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getCurrentSubscription',
        error: e,
        stackTrace: stack,
      );
      currentSubscriptionError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(CurrentSubscriptionErrorState());
    }
  }

  // Get Subscription Plans List

  GetSubscriptionPlansListModel? subscriptionPlansListModel;
  String? subscriptionPlansListError;

  Future<void> getSubscriptionPlansList() async {
    emit(SubscriptionPlansListLoadingState());
    try {
      final data = await SubscriptionsPlansList.getSubscriptionsPlansList();
      subscriptionPlansListModel = data;
      emit(SubscriptionPlansListSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getSubscriptionPlansList',
        error: e,
        stackTrace: stack,
      );
      subscriptionPlansListError = parseDioError(e);
      emit(SubscriptionPlansListErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getSubscriptionPlansList',
        error: e,
        stackTrace: stack,
      );
      subscriptionPlansListError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(SubscriptionPlansListErrorState());
    }
  }

  // Get Subscription Plan Retrieve

  GetSubscriptionPlanRetrieveModel? subscriptionPlanRetrieveModel;
  String? subscriptionPlanRetrieveError;

  Future<void> getSubscriptionPlanRetrieve({required int planId}) async {
    emit(SubscriptionPlanRetrieveLoadingState());
    try {
      final data =
          await SubscriptionPlanRetrieveRepo.getSubscriptionPlanRetrieve(
            planId: planId,
          );
      subscriptionPlanRetrieveModel = data;
      emit(SubscriptionPlanRetrieveSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during getSubscriptionPlanRetrieve',
        error: e,
        stackTrace: stack,
      );
      subscriptionPlanRetrieveError = parseDioError(e);
      emit(SubscriptionPlanRetrieveErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during getSubscriptionPlanRetrieve',
        error: e,
        stackTrace: stack,
      );
      subscriptionPlanRetrieveError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(SubscriptionPlanRetrieveErrorState());
    }
  }

  // Upload Payment Receipt

  PaymentUploadModel? paymentUploadModel;
  String? paymentUploadError;

  Future<void> uploadPaymentReceipt({
    required int plan,
    required String currencyCode,
    required double amount,
    required String paymentReceiptPath,
  }) async {
    emit(PaymentUploadLoadingState());
    try {
      final data = await PaymentUploadRepo.uploadPayment(
        plan: plan,
        currencyCode: currencyCode,
        amount: amount,
        paymentPath: paymentReceiptPath,
      );
      paymentUploadModel = data;
      emit(PaymentUploadSuccessState());
    } on DioException catch (e, stack) {
      log(
        'DioException during uploadPaymentReceipt',
        error: e,
        stackTrace: stack,
      );
      paymentUploadError = parseDioError(e);
      emit(PaymentUploadErrorState());
    } catch (e, stack) {
      log(
        'Unexpected error during uploadPaymentReceipt',
        error: e,
        stackTrace: stack,
      );
      paymentUploadError = 'حدث خطأ غير متوقع، حاول مجدداً';
      emit(PaymentUploadErrorState());
    }
  }
}
