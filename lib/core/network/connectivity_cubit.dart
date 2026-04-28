import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'connectivity_service.dart';
import 'connectivity_state.dart';

class ConnectivityCubit extends Cubit<ConnectivityState> {
  final ConnectivityService _connectivityService;
  StreamSubscription<bool>? _subscription;

  ConnectivityCubit({ConnectivityService? connectivityService})
    : _connectivityService = connectivityService ?? ConnectivityService(),
      super(const ConnectivityInitial()) {
    _init();
  }

  Future<void> _init() async {
    final isConnected = await _connectivityService.isConnected;
    emit(
      isConnected
          ? const ConnectivityConnected()
          : const ConnectivityDisconnected(),
    );

    _subscription = _connectivityService.connectionStream.listen((isConnected) {
      emit(
        isConnected
            ? const ConnectivityConnected()
            : const ConnectivityDisconnected(),
      );
    });
  }

  Future<bool> checkConnection() async {
    final isConnected = await _connectivityService.isConnected;
    if (!isConnected) {
      emit(const ConnectivityDisconnected());
    }
    return isConnected;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
