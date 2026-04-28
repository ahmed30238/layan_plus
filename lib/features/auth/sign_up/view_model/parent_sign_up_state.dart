abstract class ParentSignUpState {}

class ParentSignUpInitialState extends ParentSignUpState {}

class ParentSignUpLoadingState extends ParentSignUpState {}

class ParentSignUpSuccessState extends ParentSignUpState {}

class ParentSignUpErrorState extends ParentSignUpState {
  final String message;
  ParentSignUpErrorState({this.message = ''});
}

class ChangePasswordVisibilityState extends ParentSignUpState {}

class ChangePasswordConfirmVisibilityState extends ParentSignUpState {}
