import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/theme/text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final double height;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;

  const PrimaryButton({
    super.key,
    required this.text,
    this.icon,
    this.onTap,
    this.height = 56,
    this.borderRadius = 12,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = ResponsiveHelper.getResponsiveValue(context, mobile: height, tablet: height * 1.15);
    final effectiveRadius = ResponsiveHelper.getResponsiveValue(context, mobile: borderRadius, tablet: borderRadius * 1.2);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: effectiveHeight,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.accent,
          borderRadius: BorderRadius.circular(effectiveRadius.r ?? effectiveRadius),
          boxShadow: [
            BoxShadow(
              color: (backgroundColor ?? AppColors.accent).withValues(alpha: 0.3),
              blurRadius: 25,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 20,
                color: iconColor ?? AppColors.primary,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: textColor ?? AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final double height;
  final double borderRadius;
  final Color? borderColor;
  final Color? textColor;
  final Color? iconColor;

  const SecondaryButton({
    super.key,
    required this.text,
    this.icon,
    this.onTap,
    this.height = 56,
    this.borderRadius = 12,
    this.borderColor,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: borderColor ?? AppColors.glassBorder,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 20,
                color: iconColor ?? Colors.white,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: textColor ?? Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}