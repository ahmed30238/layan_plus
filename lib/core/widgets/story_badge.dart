import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/theme/text_styles.dart';

enum BadgeType { trending, newBadge, demo, paid }

class StoryBadge extends StatelessWidget {
  final String text;
  final BadgeType type;
  final bool useCustomColor;
  final Color? customColor;

  const StoryBadge({
    super.key,
    required this.text,
    this.type = BadgeType.trending,
    this.useCustomColor = false,
    this.customColor,
  });

  Color get _color {
    if (useCustomColor) return customColor ?? AppColors.accent;
    switch (type) {
      case BadgeType.trending:
        return AppColors.trendingBadge;
      case BadgeType.newBadge:
        return AppColors.newBadge;
      case BadgeType.demo:
        return AppColors.demoBadge;
      case BadgeType.paid:
        return AppColors.paidBadge;
    }
  }

  bool get _isDarkText => type == BadgeType.trending;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 8.w,
        vertical: 4.h,
      ),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(
          color: _color.withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        text,
        style: MainTextStyle.boldTextStyle(
          fontSize: 10,
          color: _isDarkText ? AppColors.primary : Colors.white,
        ),
      ),
    );
  }
}