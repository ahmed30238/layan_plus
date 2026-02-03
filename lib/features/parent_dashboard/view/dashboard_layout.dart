import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/dashboard_bottom_nav.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/placeholders.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/settings_body.dart';

import '../view_model/dash_board_settings_cubit.dart';
import '../view_model/navigation_cubit.dart';

class DashBoardLayout extends StatelessWidget {
  const DashBoardLayout({super.key});

  static final List<Widget> _pages = [
    const DashboardPage(),
    const RewardsPage(),
    const ReportsPage(),
    BlocProvider(
      create: (context) => DashBoardSettingsCubit(),
      child: const ProfileSettingsScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashBoardBottomNavCubit, int>(
      builder: (context, index) {
        return Scaffold(
          backgroundColor: const Color(0xFF0F172A),
          body: Stack(children: [_pages[index], const DashBoardBottomNavBar()]),
        );
      },
    );
  }
}
