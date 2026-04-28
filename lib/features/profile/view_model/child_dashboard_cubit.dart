import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/profile/model/child_dash_board_model.dart';
import 'package:layan_plus/features/profile/repo/child_dashboard_repo.dart';

abstract class ChildDashboardState {}

class ChildDashboardInitial extends ChildDashboardState {}

class ChildDashboardLoading extends ChildDashboardState {}

class ChildDashboardLoaded extends ChildDashboardState {
  final ChildDashBoardModel dashboard;
  ChildDashboardLoaded(this.dashboard);
}

class ChildDashboardError extends ChildDashboardState {
  final String message;
  ChildDashboardError(this.message);
}

class ChildDashboardCubit extends Cubit<ChildDashboardState> {
  ChildDashboardCubit() : super(ChildDashboardInitial());

  Future<void> loadDashboard() async {
    emit(ChildDashboardLoading());
    try {
      final dashboard = await ChildDashboardRepo.getChildDashboard();
      emit(ChildDashboardLoaded(dashboard));
    } catch (e) {
      emit(ChildDashboardError(e.toString()));
    }
  }

  void retry() {
    loadDashboard();
  }
}
