part of 'login_cubit.dart';

enum LoginMethod { email, google }

abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {
  final LoginMethod method;
  LoginLoadingState({this.method = LoginMethod.email});
}

class LoginSuccessState extends LoginState {
  final ParentLoginModel? loginData;
  LoginSuccessState({this.loginData});
}

class LoginRequiresStepState extends LoginState {
  final AuthStepType stepType;
  final String? stepData;
  final String? verificationType;
  final int? childId;

  LoginRequiresStepState({
    required this.stepType,
    this.stepData,
    this.verificationType,
    this.childId,
  });

  bool get requiresOtp => stepType == AuthStepType.otpVerification;
  bool get requiresEmailVerification =>
      stepType == AuthStepType.emailVerification;
  bool get requiresProfileSelection =>
      stepType == AuthStepType.profileSelection;
  bool get requiresSubscription =>
      stepType == AuthStepType.subscriptionRequired;
}

class LoginErrorState extends LoginState {
  final String message;
  final AuthStatus? authStatus;

  LoginErrorState({required this.message, this.authStatus});

  bool get isInvalidCredentials => authStatus == AuthStatus.invalidCredentials;
}

class ChangePasswordVisibilityState extends LoginState {}
