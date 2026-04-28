import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/layout/view_model/bottom_nav_bar_cubit.dart';
import '../utils/responsive_helper.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BottomNavCubit>();

    return Positioned(
      bottom: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 24,
        tablet: 32,
      ),
      left: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 16,
        tablet: 32,
      ),
      right: ResponsiveHelper.getResponsiveValue(
        context,
        mobile: 16,
        tablet: 32,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 24,
            tablet: 28,
          ).r,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 72,
              tablet: 80,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF0B1D45).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(
                ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 24,
                  tablet: 28,
                ).r,
              ),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home,
                  isActive: currentIndex == 0,
                  onTap: () => cubit.changeTab(0),
                ),
                _NavItem(
                  icon: Icons.emoji_events,
                  isActive: currentIndex == 1,
                  onTap: () => cubit.changeTab(1),
                ),
                _NavItem(
                  icon: Icons.public,
                  isActive: currentIndex == 2,
                  onTap: () => cubit.changeTab(2),
                ),
                _NavItem(
                  icon: Icons.print,
                  isActive: currentIndex == 3,
                  onTap: () => cubit.changeTab(3),
                ),
                _NavItem(
                  icon: Icons.person,
                  isActive: currentIndex == 4,
                  onTap: () => cubit.changeTab(4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.all(
          ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 10,
            tablet: 14,
          ).w,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFFFC107).withValues(alpha: 0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(
            ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 14,
              tablet: 18,
            ).r,
          ),
        ),
        child: Icon(
          icon,
          size: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 24,
            tablet: 28,
          ).sp,
          color: isActive ? const Color(0xFFFFC107) : Colors.grey.shade400,
        ),
      ),
    );
  }
}
