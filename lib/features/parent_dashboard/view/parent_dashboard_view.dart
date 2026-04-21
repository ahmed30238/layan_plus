import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/add_child_pop_up.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/navigation_cubit.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/parent_dashboard_cubit.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

import '../../../core/images/images.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ParentDashboardCubit()..loadDashboard(),
      child: const _ParentDashboardContent(),
    );
  }
}

class _ParentDashboardContent extends StatelessWidget {
  const _ParentDashboardContent();

  String _formatNumber(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      final index = int.tryParse(digit);
      return index != null ? arabicDigits[index] : digit;
    }).join();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ParentDashboardCubit, ParentDashboardState>(
      builder: (context, state) {
        if (state is ParentDashboardLoading) {
          return _buildLoadingState();
        }

        if (state is ParentDashboardError) {
          return _buildErrorState(context, state.message);
        }

        if (state is ParentDashboardLoaded) {
          return _buildContent(context, state);
        }

        return _buildLoadingState();
      },
    );
  }

  Widget _buildLoadingState() {
    return const Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xFF051129),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFFFFC107)),
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF051129),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: const Color(0xFFEF4444),
                size: 48.sp,
              ),
              SizedBox(height: 16.h),
              Text(
                'حدث خطأ',
                style: MainTextStyle.boldTextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                message,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 14,
                  color: const Color(0xFF9CA3AF),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              GlassButton(
                onTap: () {
                  context.read<ParentDashboardCubit>().retry();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.refresh_rounded,
                      color: const Color(0xFF111827),
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'إعادة المحاولة',
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ParentDashboardLoaded state) {
    final stats = state.stats;
    final hours = stats.totalReadingTimeHours ?? 0;
    final minutes = stats.totalReadingTimeMinutes ?? 0;
    final changePercent = stats.readingTimeChangePercent?.toInt() ?? 0;
    final streakDays = stats.streakDays ?? 0;
    final bestStreak = stats.bestStreakDays ?? 0;
    final completedStories = stats.completedStoriesCount ?? 0;
    final newStories = stats.newStoriesThisWeek ?? 0;
    final children = stats.children ?? [];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.overlay,
        body: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topRight,
              radius: 1.5,
              colors: [
                AppColors.deepBlue,
                AppColors.overlay,
                AppColors.darkNavy,
              ],
              stops: const [0.0, 0.4, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Main Content
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(
                    top: 100.h,
                    left: 20.w,
                    right: 20.w,
                    bottom: 100.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Header Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'نظرة عامة',
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 30,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'إليك ما يحدث مع تعلم أطفالك.',
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 14,
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      GlassButton(
                        onTap: () {
                          AddChildPopup.show(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_rounded,
                              color: const Color(0xFF111827),
                              size: 24.sp,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'إضافة ملف طفل',
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 16,
                                color: const Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Total Reading Time Card
                      GlassCard(
                        borderColor: const Color(0xFF60A5FA),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.r),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF3B82F6,
                                    ).withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(
                                    Icons.schedule_rounded,
                                    color: const Color(0xFF93C5FD),
                                    size: 28.sp,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF10B981,
                                    ).withValues(alpha: 0.2),
                                    border: Border.all(
                                      color: const Color(
                                        0xFF10B981,
                                      ).withValues(alpha: 0.3),
                                    ),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.trending_up_rounded,
                                        color: const Color(0xFF10B981),
                                        size: 12.sp,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        changePercent > 0
                                            ? '+${_formatNumber(changePercent)}%'
                                            : '${_formatNumber(changePercent)}%',
                                        style: MainTextStyle.boldTextStyle(
                                          fontSize: 10,
                                          color: const Color(0xFF10B981),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'إجمالي وقت القراءة',
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: const Color(0xFFD1D5DB),
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'دقيقة',
                                  style: MainTextStyle.regularTextStyle(
                                    fontSize: 14,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  _formatNumber(minutes),
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 30,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'ساعة',
                                  style: MainTextStyle.regularTextStyle(
                                    fontSize: 14,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  _formatNumber(hours),
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 30,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'من الأسبوع الماضي',
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 10,
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Two Column Stats
                      Row(
                        children: [
                          Expanded(
                            child: GlassCard(
                              height: 180.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8.r),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFF97316,
                                      ).withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Icon(
                                      Icons.local_fire_department_rounded,
                                      color: const Color(0xFFFDBF77),
                                      size: 28.sp,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'سلسلة التتابع',
                                        style: MainTextStyle.mediumTextStyle(
                                          fontSize: 12,
                                          color: const Color(0xFFD1D5DB),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.baseline,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Text(
                                            'يوم',
                                            style:
                                                MainTextStyle.regularTextStyle(
                                                  fontSize: 14,
                                                  color: const Color(
                                                    0xFF9CA3AF,
                                                  ),
                                                ),
                                          ),
                                          SizedBox(width: 4.w),
                                          Text(
                                            _formatNumber(streakDays),
                                            style: MainTextStyle.boldTextStyle(
                                              fontSize: 30,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFF10B981,
                                          ).withValues(alpha: 0.2),
                                          border: Border.all(
                                            color: const Color(
                                              0xFF10B981,
                                            ).withValues(alpha: 0.3),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                        child: Text(
                                          'الأفضل: ${_formatNumber(bestStreak)} يوم',
                                          style: MainTextStyle.regularTextStyle(
                                            fontSize: 10,
                                            color: const Color(0xFF10B981),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: GlassCard(
                              height: 180.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8.r),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFA855F7,
                                      ).withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Icon(
                                      Icons.menu_book_rounded,
                                      color: const Color(0xFFD8B4FE),
                                      size: 28.sp,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'القصص المكتملة',
                                        style: MainTextStyle.mediumTextStyle(
                                          fontSize: 12,
                                          color: const Color(0xFFD1D5DB),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        _formatNumber(completedStories),
                                        style: MainTextStyle.boldTextStyle(
                                          fontSize: 30,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFFA855F7,
                                          ).withValues(alpha: 0.2),
                                          border: Border.all(
                                            color: const Color(
                                              0xFFA855F7,
                                            ).withValues(alpha: 0.3),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                        child: Text(
                                          '$newStories جديدة هذا الأسبوع',
                                          style: MainTextStyle.regularTextStyle(
                                            fontSize: 10,
                                            color: const Color(0xFFD8B4FE),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      // Children Section
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'الأطفال',
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            children.isEmpty
                                ? Center(
                                    child: Text(
                                      'لا توجد أطفال مضافين',
                                      style: MainTextStyle.regularTextStyle(
                                        fontSize: 14,
                                        color: const Color(0xFF9CA3AF),
                                      ),
                                    ),
                                  )
                                : Wrap(
                                    spacing: 12.w,
                                    runSpacing: 12.h,
                                    children: children.map((child) {
                                      return ChildAvatar(
                                        imageUrl:
                                            child.avatar?.toString() ?? '',
                                        name:
                                            child.displayName ??
                                            child.name ??
                                            '',
                                        isActive: child.isActive ?? false,
                                      );
                                    }).toList(),
                                  ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Fixed Header
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.4),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24.r),
                        bottomRight: Radius.circular(24.r),
                      ),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 48.w,
                                  height: 48.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFFFFC107),
                                      width: 2,
                                    ),
                                    image: const DecorationImage(
                                      image: NetworkImage(
                                        'https://lh3.googleusercontent.com/aida-public/AB6AXuAIDgmLLAb6H3ATZHW_MllGfyg4uOjadk0Gd0cFMj5Esz5SMjiZagbjhwVT7QQzsZq_92DqAgMzlQH2_m7yN8E8NAguIxtiUpxQG77W2Zdv8UlUzlDQodzwhTuRalYA-eEoufhp-02fuc7HSQmasrLmNfUMUwb6g-lm6pqIOkjkdsW4eOxtTtksHvAvVUnG4jcWkl3f4UJhC3QdGydyaUIyh_zvblmP_5KSP0gupDmFC90cFY8ttjAdp3MxlkOaw6JgHXQImcr1yco',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 12.w,
                                    height: 12.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xFF111827),
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'أحمد ح.',
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'خطة العائلة',
                                  style: MainTextStyle.regularTextStyle(
                                    fontSize: 12,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.arrow_back_rounded,
                                color: const Color(0xFFD1D5DB),
                                size: 24.sp,
                              ),
                              onPressed: () {
                                context.go(RoutePaths.homePath);
                              },
                            ),
                            Image.asset(
                              MyImages.logo(),
                              width: 50.w,
                              height: 50.h,
                            ),

                            SizedBox(width: 16.w),
                            Stack(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.notifications_rounded,
                                    color: const Color(0xFFD1D5DB),
                                    size: 24.sp,
                                  ),
                                  onPressed: () {},
                                ),
                                Positioned(
                                  top: 8.h,
                                  right: 8.w,
                                  child: Container(
                                    width: 8.w,
                                    height: 8.w,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFEF4444),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom Navigation
            ],
          ),
        ),
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;
  final double? height;

  const GlassCard({
    super.key,
    required this.child,
    this.borderColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.1),
            Colors.white.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.37),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (borderColor != null)
            Positioned(
              top: -20.h,
              left: 0,
              right: 0,
              child: Container(
                height: 4.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [borderColor!, const Color(0xFFA855F7)],
                  ),
                ),
              ),
            ),
          child,
        ],
      ),
    );
  }
}

class GlassButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const GlassButton({super.key, required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFC107).withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class ChildAvatar extends StatelessWidget {
  final String imageUrl;
  final String name;
  final bool isActive;

  const ChildAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.isActive,
  });

  DecorationImage? _buildSafeDecorationImage() {
    final decImage = getSafeDecorationImage(imageUrl, fit: BoxFit.cover);
    if (decImage == null || !isActive) {
      return DecorationImage(
        image: const AssetImage('assets/images/placeholder.png'),
        fit: BoxFit.cover,
        colorFilter: isActive
            ? null
            : ColorFilter.mode(
                Colors.grey.withValues(alpha: 0.5),
                BlendMode.saturation,
              ),
      );
    }
    return DecorationImage(
      image: decImage.image,
      fit: BoxFit.cover,
      colorFilter: isActive
          ? null
          : ColorFilter.mode(
              Colors.grey.withValues(alpha: 0.5),
              BlendMode.saturation,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 2,
            ),
            image: _buildSafeDecorationImage(),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          name,
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
            color: isActive ? const Color(0xFFD1D5DB) : const Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}

class DashBoardNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final int index;

  const DashBoardNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<DashBoardBottomNavCubit>().changeTab(index);
      },
      child: SizedBox(
        width: 64.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFFFFC107).withValues(alpha: 0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: isActive
                    ? const Color(0xFFFFC107)
                    : const Color(0xFF9CA3AF),
                size: 20.sp,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: isActive
                  ? MainTextStyle.boldTextStyle(
                      fontSize: 10,
                      color: Colors.white,
                    )
                  : MainTextStyle.mediumTextStyle(
                      fontSize: 10,
                      color: const Color(0xFF9CA3AF),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
