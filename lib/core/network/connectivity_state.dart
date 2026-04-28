import 'package:equatable/equatable.dart';

abstract class ConnectivityState extends Equatable {
  const ConnectivityState();

  @override
  List<Object?> get props => [];
}

class ConnectivityConnected extends ConnectivityState {
  const ConnectivityConnected();
}

class ConnectivityDisconnected extends ConnectivityState {
  final String message;
  const ConnectivityDisconnected({this.message = 'No internet connection'});

  @override
  List<Object?> get props => [message];
}

class ConnectivityInitial extends ConnectivityState {
  const ConnectivityInitial();
}
