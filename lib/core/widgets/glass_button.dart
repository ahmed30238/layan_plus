import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/theme/text_styles.dart';

class GlassButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isActive;
  final double height;
  final double borderRadius;
  final Color? textColor;
  final Color? backgroundColor;
  final Color? borderColor;

  const GlassButton({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
    this.isActive = false,
    this.height = 56,
    this.borderRadius = 32,
    this.textColor,
    this.backgroundColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = ResponsiveHelper.getResponsiveValue(context, mobile: height, tablet: height * 1.15);
    final effectiveTextColor = textColor ?? (isActive ? AppColors.accent : Colors.white);
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: backgroundColor ?? (isActive 
                  ? AppColors.accent.withValues(alpha: 0.15)
                  : AppColors.glassBackground),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: borderColor ?? (isActive 
                    ? AppColors.accent.withValues(alpha: 0.4)
                    : AppColors.glassBorderLight),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    color: effectiveTextColor,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                ],
                Text(
                  text,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 18,
                    color: effectiveTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}