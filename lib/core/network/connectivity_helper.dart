import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'connectivity_cubit.dart';
import 'connectivity_state.dart';

class ConnectivityHelper {
  static bool isConnected(BuildContext context) {
    final cubit = BlocProvider.of<ConnectivityCubit>(context, listen: false);
    return cubit.state is ConnectivityConnected;
  }

  static bool isDisconnected(BuildContext context) {
    return !isConnected(context);
  }

  static Future<bool> checkAndConnect(BuildContext context) async {
    final cubit = BlocProvider.of<ConnectivityCubit>(context, listen: false);
    return await cubit.checkConnection();
  }

  static ConnectivityState getState(BuildContext context) {
    final cubit = BlocProvider.of<ConnectivityCubit>(context, listen: false);
    return cubit.state;
  }
}
