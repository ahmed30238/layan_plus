import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/model/parent_dashboard_stats_model.dart';
import 'package:layan_plus/features/parent_dashboard/repo/parent_dashboard_repo.dart';

abstract class ParentDashboardState {}

class ParentDashboardInitial extends ParentDashboardState {}

class ParentDashboardLoading extends ParentDashboardState {}

class ParentDashboardLoaded extends ParentDashboardState {
  final ParentDashboardStatsModel stats;
  ParentDashboardLoaded(this.stats);
}

class ParentDashboardError extends ParentDashboardState {
  final String message;
  ParentDashboardError(this.message);
}

class ParentDashboardCubit extends Cubit<ParentDashboardState> {
  ParentDashboardCubit() : super(ParentDashboardInitial());

  Future<void> loadDashboard() async {
    emit(ParentDashboardLoading());
    try {
      final stats = await ParentDashboardRepo.getDashboardStats();
      emit(ParentDashboardLoaded(stats));
    } catch (e) {
      emit(ParentDashboardError(e.toString()));
    }
  }

  void retry() {
    loadDashboard();
  }
}
