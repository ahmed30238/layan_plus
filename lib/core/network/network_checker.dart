import 'package:layan_plus/core/network/connectivity_cubit.dart';
import 'package:layan_plus/core/network/connectivity_state.dart';

class NetworkChecker {
  final ConnectivityCubit connectivityCubit;

  NetworkChecker(this.connectivityCubit);

  bool get isConnected => connectivityCubit.state is ConnectivityConnected;
  bool get isDisconnected =>
      connectivityCubit.state is ConnectivityDisconnected;

  Future<bool> checkConnection() async {
    return await connectivityCubit.checkConnection();
  }

  void listenToChanges({
    required void Function() onConnected,
    required void Function() onDisconnected,
  }) {
    connectivityCubit.stream.listen((state) {
      if (state is ConnectivityConnected) {
        onConnected();
      } else if (state is ConnectivityDisconnected) {
        onDisconnected();
      }
    });
  }
}
