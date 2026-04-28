import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._();
  factory ConnectivityService() => _instance;
  ConnectivityService._();

  final Connectivity _connectivity = Connectivity();
  StreamController<bool>? _connectionStreamController;
  Stream<bool>? _connectionStream;

  Stream<bool> get connectionStream {
    _connectionStreamController ??= StreamController<bool>.broadcast();
    _connectionStream = _connectivity.onConnectivityChanged.map((results) {
      final isConnected =
          results.isNotEmpty &&
          results.any((result) => result != ConnectivityResult.none);
      _connectionStreamController?.add(isConnected);
      return isConnected;
    });
    return _connectionStream!;
  }

  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return results.isNotEmpty &&
        results.any((result) => result != ConnectivityResult.none);
  }

  void dispose() {
    _connectionStreamController?.close();
  }
}
