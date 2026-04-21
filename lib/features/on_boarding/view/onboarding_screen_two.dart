import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/on_boarding/view/widgets/skip_btn.dart';

import '../../../core/images/images.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';
import '../../../core/utils/responsive_helper.dart';

class OnboardingScreenTwo extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final int currentPage;

  const OnboardingScreenTwo({
    super.key,
    required this.onNext,
    required this.onSkip,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    // final isTablet = ResponsiveHelper.isTablet(context);

    return Container(
      color: const Color(0xFF0A0C1A),
      child: Stack(
        children: [
          // Decorative background elements
          Positioned(
            top: -ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 50,
              tablet: 70,
            ).h,
            left: -ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 100,
              tablet: 150,
            ).w,
            child: Container(
              width: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 288,
                tablet: 360,
              ).w,
              height: 288.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF4D125).withValues(alpha: 0.1),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFF4D125).withValues(alpha: 0.1),
                    blurRadius: 100.r,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 200.h,
            right: -50.w,
            child: Container(
              width: 240.w,
              height: 240.h,
              decoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                    blurRadius: 80.r,
                  ),
                ],
              ),
            ),
          ),
          // Background pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: SafeNetworkImage(
                url:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuA4nMuMPUnBZSF7ID9id1JoiNM7RztHwk9xZOFdshdqV1yTkZFaqMUIQruz1CdYmtwIrsiiVzX108k3RG8T5pfmXIsfQOe_l3ADPVuvj38MLt_Ohc-c4paeXKHtRdNJCVEutXrU_qvOfEEzmaG7Fe4WudIXrY16KJlyluKe8hIeSCa4gFJCrE1U398HMmHK-XHyUBjB3z8UJt0dtO0b0925m4B7YurIW4rfJqFxUDZdQFECkmxf47OFdS-EtKlIrkaNisn9sv2hQlQ',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Content
          Column(
            children: [
              // Top navigation
              Padding(
                padding: EdgeInsets.only(top: 48.h, left: 24.w, right: 24.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(MyImages.logo(), width: 30.w, height: 30.h),

                    SkipBtn(onSkip: onSkip),
                  ],
                ),
              ),

              // Central glass container
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Glass panel
                      Container(
                        width: double.infinity,
                        constraints: BoxConstraints(maxWidth: 340.w),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFFF4D125,
                                  ).withValues(alpha: 0.15),
                                  blurRadius: 40.r,
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                // Gradient overlay
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topRight,
                                        end: Alignment.bottomLeft,
                                        colors: [
                                          const Color(
                                            0xFFF4D125,
                                          ).withValues(alpha: 0.2),
                                          Colors.transparent,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(24.r),
                                    ),
                                  ),
                                ),
                                // Icon content
                                Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(32.w),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Icon(
                                          Icons.family_restroom,
                                          size: 120.sp,
                                          color: const Color(
                                            0xFFF4D125,
                                          ).withValues(alpha: 0.8),
                                        ),
                                        // Floating hearts and stars
                                        Positioned(
                                          top: -16.h,
                                          right: -16.w,
                                          child: Icon(
                                            Icons.favorite,
                                            color: const Color(0xFFF4D125),
                                            size: 24.sp,
                                          ),
                                        ),
                                        Positioned(
                                          bottom: -8.h,
                                          left: -24.w,
                                          child: Icon(
                                            Icons.star,
                                            color: Colors.white.withValues(
                                              alpha: 0.4,
                                            ),
                                            size: 20.sp,
                                          ),
                                        ),
                                        Positioned(
                                          top: 40.h,
                                          left: -32.w,
                                          child: Icon(
                                            Icons.auto_awesome,
                                            color: const Color(
                                              0xFFF4D125,
                                            ).withValues(alpha: 0.6),
                                            size: 18.sp,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 48.h),
                      // Text content
                      Text(
                        'بناء القيم والأخلاق',
                        textAlign: TextAlign.center,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 28,
                          height: 1.2,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        width: 340.w,
                        child: Text(
                          'نركز على تعزيز القيم العائلية وبناء الشخصية للأطفال في بيئة آمنة وملهمة.',
                          textAlign: TextAlign.center,
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 18,
                            height: 1.5,
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Footer actions
              Padding(
                padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 40.h),
                child: Column(
                  children: [
                    // Progress indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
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
                          width: 24.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4D125),
                            borderRadius: BorderRadius.circular(100.r),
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
                        constraints: BoxConstraints(maxWidth: 300.w),
                        padding: EdgeInsets.symmetric(
                          horizontal: 80.w,
                          vertical: 16.h,
                        ),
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
                          mainAxisSize: MainAxisSize.min,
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
            ],
          ),
        ],
      ),
    );
  }
}
