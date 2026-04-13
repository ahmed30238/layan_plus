import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/lang/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../home_page_view.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.moreThanJustApp,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            loc.educationalCompanion,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.cyan,
              shadows: [
                Shadow(
                  blurRadius: 10,
                  color: AppColors.cyan.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            loc.heroSubtitle,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textMuted,
              height: 1.5,
            ),
          ),
          SizedBox(height: 24.h),
          StoryCard(),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: FeatureCard(
                  icon: Icons.bedtime,
                  title: loc.bedtimeAlerts,
                  subtitle: loc.bedtimeAlertsSubtitle,
                  color: Colors.indigo,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: FeatureCard(
                  icon: Icons.volunteer_activism,
                  title: loc.qualityTime,
                  subtitle: loc.qualityTimeSubtitle,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
