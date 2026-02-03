import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../view_model/dash_board_settings_cubit.dart';
import '../../view_model/dash_board_settings_state.dart';

class SettingsTabBar extends StatelessWidget {
  const SettingsTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<DashBoardSettingsCubit>();
    List<String> titles = ['الملف الشخصي', "الأمان", "الاشتراك", "التنبيهات"];
    return BlocBuilder<DashBoardSettingsCubit, DashBoardSettingsState>(
      builder: (context, state) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: List.generate(titles.length, (index) {
              bool isActive = cubit.currentIndex == index;
              return SingleTab(
                title: titles[index],
                isActive: isActive,
                onTap: () => cubit.changeCurrentIndex(index),
              );
            }),
          ),
        );
      },
    );
  }
}

class SingleTab extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const SingleTab({
    super.key,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 6.w),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF1E294B).withValues(alpha: 0.4)
              : const Color(0xFF1E294B).withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isActive
                ? const Color(0xFFFFC107).withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.37),
              blurRadius: 32.r,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              decoration: isActive
                  ? BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.5),
                          width: 2.h,
                        ),
                      ),
                    )
                  : null,
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isActive ? Colors.white : Colors.grey.shade400,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
