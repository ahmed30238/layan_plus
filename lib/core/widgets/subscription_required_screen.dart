import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';

class SubscriptionRequiredScreen extends StatelessWidget {
  final VoidCallback? onSubscribePressed;
  final VoidCallback? onGoBackPressed;
  final String? storyTitle;

  const SubscriptionRequiredScreen({
    super.key,
    this.onSubscribePressed,
    this.onGoBackPressed,
    this.storyTitle,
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
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              if (onGoBackPressed != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: onGoBackPressed,
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: AppColors.white,
                      size: 24.sp,
                    ),
                  ),
                ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(32.w),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.lock_rounded,
                            size: 80.sp,
                            color: AppColors.accent,
                          ),
                        ),
                        SizedBox(height: 40.h),
                        Text(
                          'تحتاج اشتراك',
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 32,
                            color: AppColors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          storyTitle != null
                              ? 'القصة "$storyTitle" تتطلب اشتراكاً لمتابعتها'
                              : 'هذه القصة تتطلب اشتراكاً للوصول إليها',
                          style: MainTextStyle.regularTextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          'استمتع بإمكانية الوصول غير المحدود لجميع القصص التفاعلية والمحتوى الحصري',
                          style: MainTextStyle.regularTextStyle(
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 48.h),
                        _buildBenefitsList(),
                        SizedBox(height: 48.h),
                        _buildSubscribeButton(),
                        SizedBox(height: 16.h),
                        if (onGoBackPressed != null)
                          TextButton(
                            onPressed: onGoBackPressed,
                            child: Text(
                              'العودة للقائمة',
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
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

  Widget _buildBenefitsList() {
    final benefits = [
      'وصول غير محدود لجميع القصص',
      'قصص تفاعلية حصرية',
      'تجربة تعلم ممتعة لأطفالك',
      'محتوى جديد يتم إضافته باستمرار',
    ];

    return Column(
      children: benefits.map((benefit) {
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 16.sp,
                  color: AppColors.success,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  benefit,
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSubscribeButton() {
    return GestureDetector(
      onTap: onSubscribePressed,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 18.h),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.workspace_premium_rounded,
              color: AppColors.primary,
              size: 24.sp,
            ),
            SizedBox(width: 12.w),
            Text(
              'اشترك الآن واستمتع',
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
