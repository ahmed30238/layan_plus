import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/adventures_screen/view/adventures_view.dart';
import 'package:layan_plus/features/challenge_arena/view/challenge_arena_view.dart';
import 'package:layan_plus/features/profile/view/profile_view.dart';

import '../../../core/component/bottom_nav_bar.dart';
import '../../adventures_screen/view_model/adventures_cubit.dart';
import '../../home_page/view/home_page_view.dart';
import '../../printables_screen/view/printable_screen_view.dart';
import '../view_model/bottom_nav_bar_cubit.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BottomNavCubit(),
      child: const _MainLayoutView(),
    );
  }
}

class _MainLayoutView extends StatelessWidget {
  const _MainLayoutView();

  static final _pages = [
    const HomePage(),
    const ChallengeArenaScreen(),
    BlocProvider(
      create: (context) => AdventuresCubit(),
      child: const AdventureSelectionScreen(),
    ),
    const PrintableScreens(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BottomNavCubit, int>(
        builder: (context, currentIndex) {
          return Stack(
            children: [
              IndexedStack(index: currentIndex, children: _pages),
              BottomNavBar(currentIndex: currentIndex),
            ],
          );
        },
      ),
    );
  }
}
