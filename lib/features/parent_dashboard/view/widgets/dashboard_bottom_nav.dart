import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../view_model/navigation_cubit.dart';
import '../parent_dashboard_view.dart';

class DashBoardBottomNavBar extends StatelessWidget {
  const DashBoardBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: EdgeInsets.only(top: 12.h, bottom: 24.h),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B).withValues(alpha: 0.4),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                ),
                child: BlocBuilder<DashBoardBottomNavCubit, int>(
                  builder: (context, currentIndex) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        DashBoardNavItem(
                          icon: Icons.dashboard_rounded,
                          label: 'الرئيسية',
                          index: 0,
                          isActive: currentIndex == 0,
                        ),
                        DashBoardNavItem(
                          icon: Icons.emoji_events_rounded,
                          label: 'الجوائز',
                          index: 1,
                          isActive: currentIndex == 1,
                        ),
                        DashBoardNavItem(
                          icon: Icons.bar_chart_rounded,
                          label: 'التقارير',
                          index: 2,
                          isActive: currentIndex == 2,
                        ),
                        DashBoardNavItem(
                          icon: Icons.settings_rounded,
                          label: 'الإعدادات',
                          index: 3,
                          isActive: currentIndex == 3,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
