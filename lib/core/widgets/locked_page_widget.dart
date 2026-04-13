import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';

class LockedPageWidget extends StatelessWidget {
  final VoidCallback? onSubscribePressed;
  final bool showSubscribeButton;

  const LockedPageWidget({
    super.key,
    this.onSubscribePressed,
    this.showSubscribeButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.lock_rounded,
                    size: 64.sp,
                    color: AppColors.accent,
                  ),
                ),
                SizedBox(height: 32.h),
                Text(
                  'صفحة مقفلة',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 28,
                    color: AppColors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                Text(
                  'هذه الصفحة تتطلب اشتراكاً لمتابعتها',
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Text(
                  'قم بالاشتراك للوصول إلى جميع صفحات القصة',
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (showSubscribeButton) ...[
                  SizedBox(height: 48.h),
                  _buildSubscribeButton(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubscribeButton() {
    return GestureDetector(
      onTap: onSubscribePressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 32.w,
          vertical: 16.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(32.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.workspace_premium_rounded,
              color: AppColors.primary,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Text(
              'اشترك الآن',
              style: MainTextStyle.boldTextStyle(
                fontSize: 18,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
