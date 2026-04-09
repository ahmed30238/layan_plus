import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import 'package:layan_plus/core/theme/app_colors.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final double blur;
  final VoidCallback? onTap;
  final bool adjustForTablet;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 16,
    this.backgroundColor,
    this.borderColor,
    this.blur = 16,
    this.onTap,
    this.adjustForTablet = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectivePadding = adjustForTablet && ResponsiveHelper.isTablet(context)
        ? (padding != null 
            ? _scalePadding(context, padding!) 
            : Spacing.paddingAll(20))
        : padding ?? Spacing.paddingAll(16);

    final effectiveBorderRadius = adjustForTablet && ResponsiveHelper.isTablet(context)
        ? borderRadius * 1.3
        : borderRadius;

    final effectiveBlur = adjustForTablet && ResponsiveHelper.isTablet(context)
        ? blur * 1.3
        : blur;

    return Container(
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(effectiveBorderRadius.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: effectiveBlur, sigmaY: effectiveBlur),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: effectivePadding,
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.glassBackground,
                borderRadius: BorderRadius.circular(effectiveBorderRadius.r),
                border: Border.all(
                  color: borderColor ?? AppColors.glassBorder,
                  width: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 1,
                    tablet: 1.5,
                  ),
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  EdgeInsetsGeometry _scalePadding(BuildContext context, EdgeInsetsGeometry padding) {
    if (padding is EdgeInsets) {
      return EdgeInsets.symmetric(
        horizontal: padding.horizontal * 1.3,
        vertical: padding.vertical * 1.3,
      );
    }
    return padding;
  }
}