import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/images/images.dart';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/widgets/buttons.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';

import '../../../../core/routing/routes.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isAuthenticated = UserData().isLoggedIn;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.background,
            AppColors.primaryLight,
            AppColors.background,
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24.r),
          bottomRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(MyImages.logo(), width: 60.w, height: 40.h),
                  ],
                ),
                if (isAuthenticated)
                  GestureDetector(
                    onTap: () => UserData().logout(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.05),
                        border: Border.all(
                          color: AppColors.white.withValues(alpha: 0.15),
                        ),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        loc.logout,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 13,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  )
                else
                  GestureDetector(
                    onTap: () => context.push(RoutePaths.profileSelectionView),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.05),
                        border: Border.all(
                          color: AppColors.white.withValues(alpha: 0.15),
                        ),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        loc.login,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 13,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.blue500.withValues(alpha: 0.1),
                    border: Border.all(
                      color: AppColors.blue400.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.diversity_1,
                        size: 14.sp,
                        color: AppColors.blue200,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        loc.familyQualityTimeAmbassador,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 11,
                          color: AppColors.blue200,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  loc.makeYourGathering,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 36,
                    color: AppColors.white,
                    height: 1.2,
                  ),
                ),
                Text(
                  loc.beautifulAroundPhone,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 36,
                    color: AppColors.accentLight,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  loc.headerSubtitle,
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: AppColors.blue100.withValues(alpha: 0.7),
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 24.h),
                if (!isAuthenticated) ...[
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      text: loc.startFamilyJourney,
                      icon: Icons.rocket_launch,
                      onTap: () => context.push("/profile_selection_screen"),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  SizedBox(
                    width: double.infinity,
                    child: SecondaryButton(
                      text: loc.guestTour,
                      icon: Icons.explore,
                      onTap: () {},
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
