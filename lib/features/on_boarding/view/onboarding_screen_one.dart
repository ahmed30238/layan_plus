import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/on_boarding/view/widgets/skip_btn.dart';

import '../../../core/images/images.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';
import '../../../core/utils/responsive_helper.dart';

class OnboardingScreenOne extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final int currentPage;

  const OnboardingScreenOne({
    super.key,
    required this.onNext,
    required this.onSkip,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0.7, -0.7),
          radius: 1.5,
          colors: [const Color(0xFF1A237E), const Color(0xFF0A0C1A)],
        ),
      ),
      child: Stack(
        children: [
          // Content
          Column(
            children: [
              // Top bar
              Padding(
                padding: EdgeInsets.only(
                  top: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 48,
                    tablet: 64,
                  ).h,
                  left: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 24,
                    tablet: 48,
                  ).w,
                  right: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 24,
                    tablet: 48,
                  ).w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      MyImages.logo(),
                      width: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 30,
                        tablet: 40,
                      ).w,
                      height: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 30,
                        tablet: 40,
                      ).h,
                    ),

                    SkipBtn(onSkip: onSkip),
                  ],
                ),
              ),

              // Main content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Glass card
                      Container(
                        width: double.infinity,
                        constraints: BoxConstraints(maxWidth: 340.w),
                        padding: EdgeInsets.all(32.w),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 24.r,
                              offset: Offset(0, 8.h),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Glow effect
                            Positioned(
                              top: -96.h,
                              right: -96.w,
                              child: Container(
                                width: 192.w,
                                height: 192.h,
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFF4D125,
                                  ).withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFFF4D125,
                                      ).withValues(alpha: 0.2),
                                      blurRadius: 96.r,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                // Image
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: SafeBoxDecoration(
                                    url:
                                        'https://lh3.googleusercontent.com/aida-public/AB6AXuDmwDITtqJgAnCaQ9HjT9cNXk3Ann06M3DY1TOSByy5aHxFzBxgoDY4lQw-XGI-T91w7S4eAS5ZkrEUvO06Id8c18WQWO2gPUe1Cj9a624spjuDsHiUiz2LB6UYJBv3PDa3-BxPzvnFxGaDUnyZhu4WIYLkRxUg9ciO66i7mHQSBhBU_RPmhYWNJ-PXiX1ZBUvu4oiFBNKWdLuFHpBbJfw6yXQHRlvwbPTBdGA1o5h9gV76-GJVTZePnIlOZBgBS5UZ6DIGYt3WLz8',
                                    borderRadius: BorderRadius.circular(24.r),
                                  ),
                                ),
                                SizedBox(height: 32.h),
                                // Text content
                                Text(
                                  'قصص تفاعلية ساحرة',
                                  textAlign: TextAlign.center,
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 28,
                                    height: 1.2,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  'استكشف عالمًا من القصص التفاعلية التي تأخذك في رحلة ساحرة وملهمة تختار فيها مسارك الخاص.',
                                  textAlign: TextAlign.center,
                                  style: MainTextStyle.mediumTextStyle(
                                    fontSize: 18,
                                    height: 1.5,
                                    color: Colors.white.withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom section
              Padding(
                padding: EdgeInsets.all(32.w),
                child: Column(
                  children: [
                    // Page indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 8.h,
                          width: 24.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4D125),
                            borderRadius: BorderRadius.circular(100.r),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFFF4D125,
                                ).withValues(alpha: 0.5),
                                blurRadius: 10.r,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Container(
                          height: 8.h,
                          width: 8.w,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Container(
                          height: 8.h,
                          width: 8.w,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h),
                    // Next button
                    GestureDetector(
                      onTap: onNext,
                      child: Container(
                        width: double.infinity,
                        height: 64.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4D125),
                          borderRadius: BorderRadius.circular(100.r),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFF4D125,
                              ).withValues(alpha: 0.2),
                              blurRadius: 20.r,
                              offset: Offset(0, 8.h),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'التالي',
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 18,
                                color: const Color(0xFF0A0C1A),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Icon(
                              Icons.arrow_back,
                              color: const Color(0xFF0A0C1A),
                              size: 24.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ],
      ),
    );
  }
}
