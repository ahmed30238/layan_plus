import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/awards_page.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/children_state.dart';

import '../parent_dashboard_view.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ParentDashboard();
  }
}

class RewardsPage extends StatelessWidget {
  const RewardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChildrenCubit(),
      child: const ManageChildrenScreen(),
    );
  }
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'صفحة التقارير (قيد التصميم)',
        style: TextStyle(fontSize: 14, color: Colors.white),
      ),
    );
  }
}
