import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/dashboard_bottom_nav.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/placeholders.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/settings_body.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/navigation_cubit.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/dash_board_settings_cubit.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/children_state.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/reports_state.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/subscription_state.dart';

class DashBoardLayout extends StatelessWidget {
  const DashBoardLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DashBoardBottomNavCubit()),
        BlocProvider(create: (_) => DashBoardSettingsCubit()),
        BlocProvider(create: (_) => ChildrenCubit()),
        BlocProvider(create: (_) => ReportsCubit()),
        BlocProvider(create: (_) => SubscriptionCubit()),
      ],
      child: BlocBuilder<DashBoardBottomNavCubit, int>(
        builder: (context, index) {
          return Scaffold(
            backgroundColor: const Color(0xFF0F172A),
            body: Stack(
              children: [_buildPage(index), const DashBoardBottomNavBar()],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return const DashboardPage();
      case 1:
        return const RewardsPage();
      case 2:
        return const ReportsPagePlaceholder();
      case 3:
        return const ProfileSettingsScreenWrapper();
      default:
        return const DashboardPage();
    }
  }
}

class ProfileSettingsScreenWrapper extends StatefulWidget {
  const ProfileSettingsScreenWrapper({super.key});

  @override
  State<ProfileSettingsScreenWrapper> createState() =>
      _ProfileSettingsScreenWrapperState();
}

class _ProfileSettingsScreenWrapperState
    extends State<ProfileSettingsScreenWrapper> {
  @override
  void initState() {
    super.initState();
    context.read<DashBoardSettingsCubit>().getProfile();
    context.read<DashBoardSettingsCubit>().getSubscriptionStatus();
  }

  @override
  Widget build(BuildContext context) {
    return const ProfileSettingsScreen();
  }
}

class ReportsPagePlaceholder extends StatefulWidget {
  const ReportsPagePlaceholder({super.key});

  @override
  State<ReportsPagePlaceholder> createState() => _ReportsPagePlaceholderState();
}

class _ReportsPagePlaceholderState extends State<ReportsPagePlaceholder> {
  @override
  void initState() {
    super.initState();
    context.read<ReportsCubit>().loadReports();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      builder: (context, state) {
        if (state is ReportsLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFD60A)),
          );
        }

        if (state is ReportsError) {
          final loc = AppLocalizations.of(context);
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.message,
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.read<ReportsCubit>().loadReports(),
                  child: Text(loc?.retry ?? 'Retry'),
                ),
              ],
            ),
          );
        }

        return const _ReportsPageContent();
      },
    );
  }
}

class _ReportsPageContent extends StatelessWidget {
  const _ReportsPageContent();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReportsCubit>();
    final reports = cubit.reports;
    final loc = AppLocalizations.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              loc?.reports ?? 'Reports',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              loc?.trackChildrenProgress ?? "Track your children's progress",
              style: const TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
            ),
            const SizedBox(height: 24),
            if (reports.isEmpty)
              Center(
                child: Text(
                  loc?.noReportsYet ?? 'No reports available yet',
                  style: const TextStyle(color: Colors.white70),
                ),
              )
            else
              ...reports.map(
                (report) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: Colors.white.withValues(alpha: 0.05),
                  child: ListTile(
                    title: Text(
                      report.title,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      report.date,
                      style: const TextStyle(color: Colors.white54),
                    ),
                    trailing: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white54,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
