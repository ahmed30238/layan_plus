import 'package:flutter/material.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/awards_page.dart';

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
    return ManageChildrenScreen();
  }
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'صفحة التقارير (قيد التصميم)',
        style: MainTextStyle.regularTextStyle(fontSize: 14, color: Colors.white),
      ),
    );
  }
}
