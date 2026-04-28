abstract class BaseState {
  const BaseState();
}

class InitialState extends BaseState {}

class LoadingState extends BaseState {}

class SuccessState<T> extends BaseState {
  final T data;
  const SuccessState(this.data);
}

class ErrorState extends BaseState {
  final String message;
  const ErrorState(this.message);
}

class LoadingWithDataState<T> extends BaseState {
  final T data;
  const LoadingWithDataState(this.data);
}
