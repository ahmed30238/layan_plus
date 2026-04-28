import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/cach_helper.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingState());

  // Call this when user completes onboarding
  Future<void> completeOnboarding() async {
    await CacheHelper.setOnboardingCompleted();
  }
}
