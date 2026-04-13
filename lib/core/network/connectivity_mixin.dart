import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/network/connectivity_cubit.dart';
import 'package:layan_plus/core/network/connectivity_state.dart';

mixin ConnectivityMixin<T extends StatefulWidget> on State<T> {
  late final ConnectivityCubit _connectivityCubit;

  @override
  void initState() {
    super.initState();
    _connectivityCubit = context.read<ConnectivityCubit>();
  }

  bool get isConnected => _connectivityCubit.state is ConnectivityConnected;
  
  bool get isDisconnected => _connectivityCubit.state is ConnectivityDisconnected;

  Stream<ConnectivityState> get connectivityStream => _connectivityCubit.stream;

  Future<bool> checkConnectivity() async {
    return await _connectivityCubit.checkConnection();
  }
}

class ConnectivityWrapper extends StatelessWidget {
  final Widget child;
  final Widget? disconnectedWidget;
  final bool showDisconnectedOverlay;

  const ConnectivityWrapper({
    super.key,
    required this.child,
    this.disconnectedWidget,
    this.showDisconnectedOverlay = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectivityCubit, ConnectivityState>(
      builder: (context, state) {
        if (showDisconnectedOverlay && state is ConnectivityDisconnected) {
          return Stack(
            children: [
              child,
              disconnectedWidget ?? 
              const Positioned.fill(
                child: ColoredBox(
                  color: Color(0xFF051129),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
            ],
          );
        }
        return child;
      },
    );
  }
}