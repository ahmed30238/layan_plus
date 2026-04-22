import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/language_cubit.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import 'package:layan_plus/features/profile/view_model/child_dashboard_cubit.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChildDashboardCubit()..loadDashboard(),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: ResponsiveHelper.isTablet(context)
              ? _buildTabletLayout(context)
              : _buildMobileLayout(context),
        ),
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return BlocBuilder<ChildDashboardCubit, ChildDashboardState>(
      builder: (context, state) {
        return _buildContent(context, state);
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return BlocBuilder<ChildDashboardCubit, ChildDashboardState>(
      builder: (context, state) {
        return _buildContent(context, state);
      },
    );
  }

  Widget _buildContent(BuildContext context, ChildDashboardState state) {
    final loc = AppLocalizations.of(context);
    String userName = UserData().userName ?? 'المستخدم';
    String? userAvatar = UserData().userAvatar;
    int? points;
    int? level;
    String? message;

    if (state is ChildDashboardLoaded) {
      final dashboard = state.dashboard;
      userName =
          dashboard.displayName ??
          dashboard.childName ??
          dashboard.name ??
          userName;
      userAvatar = dashboard.avatar?.toString() ?? userAvatar;
      points = dashboard.points;
      level = dashboard.level;
      message = dashboard.message;
    }

    if (state is ChildDashboardLoading) {
      return Stack(
        children: [
          _buildBackgroundElements(context),
          Center(
            child: CircularProgressIndicator(color: const Color(0xFFFFC107)),
          ),
        ],
      );
    }

    if (state is ChildDashboardError) {
      return Stack(
        children: [
          _buildBackgroundElements(context),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 48.sp),
                SizedBox(height: 16.h),
                Text(
                  loc?.errorOccurred ?? 'Error',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  state.message,
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: Colors.grey[400] ?? Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24.h),
                ElevatedButton(
                  onPressed: () {
                    context.read<ChildDashboardCubit>().retry();
                  },
                  child: Text(loc?.retry ?? 'Retry'),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Stack(
      children: [
        _buildBackgroundElements(context),
        Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: Spacing.paddingSymmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                children: [
                  SizedBox(height: 80.h),
                  _buildProfileCard(
                    context,
                    userName,
                    userAvatar,
                    points,
                    level,
                    message,
                  ),
                  Spacing.verticalL(),
                  _buildBadgesSection(context),
                  Spacing.verticalL(),
                  _buildLeaderboard(context),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBackgroundElements(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);
    final scaleFactor = isTablet ? 1.3 : 1.0;

    return Stack(
      children: [
        Positioned(
          top: -50.h * scaleFactor,
          left: -50.w * scaleFactor,
          child: Container(
            width: 500.w * scaleFactor,
            height: 500.h * scaleFactor,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.blue.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: Container(),
            ),
          ),
        ),
        Positioned(
          top: 150.h * scaleFactor,
          right: -50.w * scaleFactor,
          child: Container(
            width: 400.w * scaleFactor,
            height: 400.h * scaleFactor,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.purple.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: Container(),
            ),
          ),
        ),
        Positioned(
          bottom: -50.h * scaleFactor,
          left: 80.w * scaleFactor,
          child: Container(
            width: 600.w * scaleFactor,
            height: 600.h * scaleFactor,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF10213E).withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF051628).withValues(alpha: 0.7),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.05),
                width: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 1,
                  tablet: 1.5,
                ),
              ),
            ),
          ),
          padding: EdgeInsets.only(
            top: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 52,
            ),
            bottom: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 12,
              tablet: 16,
            ),
            left: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 16,
              tablet: 24,
            ),
            right: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 16,
              tablet: 24,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildHeaderButton(
                context,
                Icons.arrow_back_rounded,
                () => context.pop(),
              ),
              Text(
                loc.myProfile,
                style: MainTextStyle.boldTextStyle(
                  fontSize: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 18,
                    tablet: 22,
                  ),
                  color: Colors.white,
                ),
              ),
              _buildHeaderButton(context, Icons.settings_rounded, () {
                _showSettingsBottomSheet(context);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderButton(
    BuildContext context,
    IconData icon,
    VoidCallback? onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(
          ResponsiveHelper.getResponsiveValue(context, mobile: 8, tablet: 10).r,
        ),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.0),
        ),
        child: Icon(
          icon,
          color: Colors.white.withValues(alpha: 0.8),
          size: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 24,
            tablet: 28,
          ).sp,
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20.r),
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.05),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    color: AppColors.white.withValues(alpha: 0.7),
                    size: 14.sp,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    label,
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 12,
                      color: AppColors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    String userName,
    String? userAvatar,
    int? points,
    int? level,
    String? message,
  ) {
    final displayPoints = points?.toString() ?? '0';
    final displayLevel = level?.toString() ?? '1';
    final displayMessage =
        message ?? 'أحب قراءة قصص الأنبياء وتعلّم كلمات عربية جديدة!';
    final loc = AppLocalizations.of(context)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(
        ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r,
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(
              ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 24,
                tablet: 32,
              ).r,
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 1,
                tablet: 1.5,
              ),
            ),
          ),
          padding: EdgeInsets.all(
            ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 24,
              tablet: 32,
            ).r,
          ),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 112.r,
                    height: 112.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF051628).withValues(alpha: 0.5),
                          width: 4,
                        ),
                      ),
                      child: ClipOval(
                        child: SafeNetworkImage(
                          url: userAvatar,
                          fit: BoxFit.cover,
                          customPlaceholder: _buildAvatarPlaceholder(),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -12.h,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFC107), Color(0xFFFFEB3B)],
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: const Color(0xFF051628),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.emoji_events_rounded,
                              color: const Color(0xFF051628),
                              size: 12.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'مستكشف $displayLevel',
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 12,
                                color: const Color(0xFF051628),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildActionButton(
                          context,
                          Icons.swap_horiz_rounded,
                          loc.changeProfile,
                          () {
                            context.push(RoutePaths.profileSelectionView);
                          },
                        ),
                        SizedBox(width: 8.w),
                        _buildActionButton(
                          context,
                          Icons.edit_rounded,
                          loc.edit,
                          () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Text(
                userName,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 24,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8.h),
              if (message != null && message.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    '"$displayMessage"',
                    textAlign: TextAlign.center,
                    style: MainTextStyle.regularTextStyle(
                      fontSize: 14,
                      color: Colors.grey[300] ?? Colors.white70,
                      height: 1.5,
                    ),
                  ),
                ),
              SizedBox(height: 32.h),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(displayPoints, loc.experiencePoints),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildStatCard(displayLevel, loc.level)),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildStatCard('٠', loc.badge)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarPlaceholder() {
    return Container(
      color: Colors.grey[300],
      child: Icon(Icons.person, size: 50.sp, color: Colors.grey[600]),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Column(
            children: [
              Text(
                value,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                label,
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: Colors.grey[400] ?? Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadgesSection(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 4,
              tablet: 8,
            ).w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(
                      ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 6,
                        tablet: 8,
                      ).r,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 8,
                          tablet: 10,
                        ).r,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.emoji_events_rounded,
                      color: const Color(0xFFFFC107),
                      size: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 18,
                        tablet: 22,
                      ).sp,
                    ),
                  ),
                  SizedBox(
                    width: ResponsiveHelper.getResponsiveValue(
                      context,
                      mobile: 8,
                      tablet: 12,
                    ).w,
                  ),
                  Text(
                    loc.badgesCollection,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Text(
                loc.viewAll,
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: Colors.grey[400] ?? Colors.white70,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 140.h,
          child: ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              switch (index) {
                case 0:
                  return _buildBadge(
                    Icons.star_rounded,
                    loc.friends,
                    const Color(0xFFFFC107),
                  );
                case 1:
                  return _buildBadge(
                    Icons.emoji_events_rounded,
                    loc.level,
                    const Color(0xFF9C27B0),
                  );
                case 2:
                  return _buildBadge(
                    Icons.emoji_events_rounded,
                    loc.experiencePoints,
                    const Color(0xFFFF9800),
                  );
                case 3:
                  return _buildBadge(
                    Icons.emoji_objects_rounded,
                    loc.badge,
                    const Color(0xFF4CAF50),
                  );
                default:
                  return _buildBadge(
                    Icons.menu_book_rounded,
                    loc.storyworm,
                    Colors.purple,
                  );
              }
            },
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(IconData icon, String label, Color color) {
    return Container(
      width: 110.w,
      margin: EdgeInsets.only(left: 12.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            padding: EdgeInsets.all(16.r),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        color.withValues(alpha: 0.2),
                        color.withValues(alpha: 0.05),
                      ],
                    ),
                    border: Border.all(color: color.withValues(alpha: 0.3)),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.15),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: color.withValues(alpha: 0.8),
                    size: 24.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 11,
                    color: Colors.grey[200] ?? Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboard(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(
        ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r,
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(
              ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 24,
                tablet: 32,
              ).r,
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          padding: EdgeInsets.all(
            ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 20,
              tablet: 28,
            ).r,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'لوحة الصدارة',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 18,
                        tablet: 22,
                      ),
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 8,
                          tablet: 10,
                        ).r,
                      ),
                    ),
                    padding: EdgeInsets.all(
                      ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 4,
                        tablet: 6,
                      ).r,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          loc.leaderboard,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: ResponsiveHelper.getResponsiveValue(
                              context,
                              mobile: 18,
                              tablet: 22,
                            ),
                            color: Colors.white,
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(
                                  ResponsiveHelper.getResponsiveValue(
                                    context,
                                    mobile: 6,
                                    tablet: 8,
                                  ).r,
                                ),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              child: Text(
                                loc.friends,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 12,
                                  color: const Color(0xFFFFC107),
                                ),
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(
                                  ResponsiveHelper.getResponsiveValue(
                                    context,
                                    mobile: 6,
                                    tablet: 8,
                                  ).r,
                                ),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              child: Text(
                                loc.all,
                                style: MainTextStyle.mediumTextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[400] ?? Colors.white70,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              _buildLeaderboardItem(
                '#١',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuABdUbOzg3kQcYcMQD75z48qDkqd-ej5NyIHpnvRudWvFrWjMHjOAr6MlgLSkMjRQW2XPKjRKAslXFGwcdoOg4PEEXOlN6AzIDCis5NRZVgZeG5j1xP5xWdns30fHJAgDYMe4-RmqNg9Efu8c3WbxixxCicegk94DmsWFgg86fhAnhVsUxJVMvKKl-3IfAIRnXbDlo4fjqAnF051wTJJXbH18c1BxHzgOFB88q5ERkM_dHu4jI8MZNud6UTGe3FRrUy7Dhz1Cll8hs',
                'عمر',
                '١,٤٥٠',
                false,
              ),
              SizedBox(height: 12.h),
              _buildLeaderboardItem('#٢', '', 'أنت', '٠', true),
              SizedBox(height: 12.h),
              _buildLeaderboardItem('#٣', '', 'يوسف', '٠', false),
              SizedBox(height: 20.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_rounded,
                          color: const Color(0xFFFFC107),
                          size: 18.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'البحث عن أصدقاء',
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: const Color(0xFFFFC107),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboardItem(
    String rank,
    String avatar,
    String name,
    String score,
    bool isYou,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: isYou
            ? LinearGradient(
                colors: [
                  const Color(0xFFFFC107).withValues(alpha: 0.1),
                  Colors.transparent,
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(16.r),
        border: isYou
            ? Border.all(color: const Color(0xFFFFC107).withValues(alpha: 0.2))
            : null,
      ),
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          SizedBox(
            width: 24.w,
            child: Text(
              rank,
              textAlign: TextAlign.center,
              style: MainTextStyle.boldTextStyle(
                fontSize: 18,
                color: rank == '#١'
                    ? const Color(0xFFFFC107)
                    : isYou
                    ? Colors.grey[300] ?? Colors.white70
                    : Colors.grey[400] ?? Colors.white70,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: isYou
                  ? Border.all(color: const Color(0xFFFFC107), width: 2)
                  : null,
            ),
            child: ClipOval(
              child: SafeNetworkImage(
                url: avatar,
                fit: BoxFit.cover,
                customPlaceholder: Container(
                  color: Colors.grey[400],
                  child: Icon(Icons.person, size: 24.sp, color: Colors.white),
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Row(
              children: [
                Text(
                  name,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                if (isYou) ...[
                  SizedBox(width: 8.w),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
                    child: Text(
                      'أنا',
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 10,
                        color: const Color(0xFF051628),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            score,
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
              color: isYou
                  ? const Color(0xFFFFC107)
                  : Colors.grey[400] ?? Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  void _showSettingsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<ChildDashboardCubit>()),
          BlocProvider.value(value: context.read<LanguageCubit>()),
        ],
        child: const _SettingsBottomSheet(),
      ),
    );
  }
}

class _SettingsBottomSheet extends StatefulWidget {
  const _SettingsBottomSheet();

  @override
  State<_SettingsBottomSheet> createState() => _SettingsBottomSheetState();
}

class _SettingsBottomSheetState extends State<_SettingsBottomSheet> {
  late LanguageCubit languageCubit;
  late String currentLang;

  @override
  Widget build(BuildContext context) {
    languageCubit = context.read<LanguageCubit>();
    currentLang = languageCubit.state.languageCode;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF051628),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            margin: EdgeInsets.only(top: 12.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(24.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الإعدادات',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'تغيير اللغة',
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 16,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 12.h),
                _buildLanguageOption('ar', 'العربية'),
                SizedBox(height: 8.h),
                _buildLanguageOption('en', 'English'),
                SizedBox(height: 24.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(String langCode, String langName) {
    final isSelected = currentLang == langCode;

    return GestureDetector(
      onTap: () {
        languageCubit.changeLanguage(langCode);
        setState(() {
          currentLang = langCode;
        });
        Navigator.of(context).pop();
      },
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFFC107).withValues(alpha: 0.1)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFFC107)
                : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          children: [
            Text(
              langName,
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
                color: isSelected ? const Color(0xFFFFC107) : Colors.white,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: const Color(0xFFFFC107),
                size: 24.sp,
              ),
          ],
        ),
      ),
    );
  }
}
