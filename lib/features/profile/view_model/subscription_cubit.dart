import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/profile/repo/get_public_subscription_status_repo.dart';
import 'package:layan_plus/features/parent_dashboard/model/get_subscription_status_model.dart';

enum SubscriptionStatus { initial, loading, loaded, error }

class SubscriptionState {
  final SubscriptionStatus status;
  final GetSubscriptionStatusModel? subscriptionModel;
  final String? errorMessage;

  const SubscriptionState({
    this.status = SubscriptionStatus.initial,
    this.subscriptionModel,
    this.errorMessage,
  });

  bool get isSubscribed => subscriptionModel?.isSubscribed == true;

  SubscriptionState copyWith({
    SubscriptionStatus? status,
    GetSubscriptionStatusModel? subscriptionModel,
    String? errorMessage,
  }) {
    return SubscriptionState(
      status: status ?? this.status,
      subscriptionModel: subscriptionModel ?? this.subscriptionModel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(const SubscriptionState());

  Future<void> loadSubscriptionStatus() async {
    emit(state.copyWith(status: SubscriptionStatus.loading));
    try {
      final model =
          await GetPublicSubscriptionStatusRepo.getSubscriptionStatus();
      emit(
        state.copyWith(
          status: SubscriptionStatus.loaded,
          subscriptionModel: model,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SubscriptionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void clear() {
    emit(const SubscriptionState());
  }
}
