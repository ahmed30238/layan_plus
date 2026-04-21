import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/images/images.dart';
import '../../../core/utils/responsive_helper.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

class OnboardingScreenThree extends StatelessWidget {
  final VoidCallback onStart;
  final VoidCallback onBack;
  final int currentPage;

  const OnboardingScreenThree({
    super.key,
    required this.onStart,
    required this.onBack,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    // final isTablet = ResponsiveHelper.isTablet(context);

    return Container(
      color: const Color(0xFF0A0A1A),
      child: Stack(
        children: [
          // Decorative glow backgrounds
          Positioned(
            top: -ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 80,
              tablet: 100,
            ).h,
            right: -ResponsiveHelper.getResponsiveValue(
              context,
              mobile: 80,
              tablet: 120,
            ).w,
            child: Container(
              width: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 256,
                tablet: 320,
              ).w,
              height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 256,
                tablet: 320,
              ).h,
              decoration: BoxDecoration(
                color: const Color(0xFFF4D125).withValues(alpha: 0.2),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFF4D125).withValues(alpha: 0.2),
                    blurRadius: 80.r,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height / 2,
            left: MediaQuery.of(context).size.width / 2,
            child: Transform.translate(
              offset: Offset(-160.w, -160.h),
              child: Container(
                width: 320.w,
                height: 320.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF3B82F6).withValues(alpha: 0.1),
                      blurRadius: 100.r,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                // Top navigation
                Padding(
                  padding: EdgeInsets.only(top: 48.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: onBack,
                        child: Row(
                          children: [
                            Icon(
                              Icons.chevron_left,
                              color: Colors.white.withValues(alpha: 0.5),
                              size: 24.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'الرجوع',
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 14,
                                color: Colors.white.withValues(alpha: 0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Image.asset(MyImages.logo(), width: 30.w, height: 30.h),
                    ],
                  ),
                ),

                // Content container
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      // Glassmorphic illustration card
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        constraints: BoxConstraints(minHeight: 380.h),
                        padding: EdgeInsets.all(32.w),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Glow effect
                            Positioned.fill(
                              child: Center(
                                child: Transform.scale(
                                  scale: 0.75,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFF4D125,
                                      ).withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(
                                            0xFFF4D125,
                                          ).withValues(alpha: 0.1),
                                          blurRadius: 96.r,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Main image
                            Center(
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: SafeNetworkImage(
                                  url:
                                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBeSmXyKXxVzxYgHb6KrOgLMfL8Hv0cSbhGRS42thRzZX9D_ceKl3DjiTOjc92GoRGK5GJy9oMbqDxEB2FUeaKSs8f3ZLdVWm7JK9A_dSxUM4F4yJ0x2cPxKD9vpW9hAl2pxcQcBYjSustQP1kbiB7UbmUmAfW1P1TPeDTH5QzPjHS346xwhI-dxoQks_weHeEJ7cOSQc4df8jHyIB3_9j6cjBYlv8bBC2cVFRaREbpWnekj4va2tr-RuC-VQza2KeW-CJncU7Xnw8',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            // Floating glass accents
                            Positioned(
                              top: 16.h,
                              right: 40.w,
                              child: Container(
                                width: 64.w,
                                height: 64.h,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.05),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.1),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(
                                        0xFFF4D125,
                                      ).withValues(alpha: 0.2),
                                      blurRadius: 40.r,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.star,
                                  color: const Color(0xFFF4D125),
                                  size: 24.sp,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 40.h,
                              left: 16.w,
                              child: Container(
                                width: 48.w,
                                height: 48.h,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.05),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.1),
                                  ),
                                ),
                                child: Icon(
                                  Icons.emoji_events,
                                  color: const Color(0xFFF4D125),
                                  size: 20.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Text content
                      SizedBox(height: 40.h),
                      Text(
                        'تحديات وجوائز ممتعة',
                        textAlign: TextAlign.center,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 32,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Text(
                          'استمتع بتحديات يومية واربح جوائز قيمة وحصرية مع ليان بلس. صممنا لك تجربة مليئة بالمكافآت.',
                          textAlign: TextAlign.center,
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 16,
                            height: 1.5,
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ),

                      // Pagination dots
                      SizedBox(height: 32.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 6.h,
                            width: 6.w,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Container(
                            height: 6.h,
                            width: 6.w,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Container(
                            height: 6.h,
                            width: 32.w,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF4D125),
                              borderRadius: BorderRadius.circular(100.r),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFFF4D125,
                                  ).withValues(alpha: 0.4),
                                  blurRadius: 10.r,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                    ],
                  ),
                ),

                // CTA Button
                Column(
                  children: [
                    GestureDetector(
                      onTap: onStart,
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4D125),
                          borderRadius: BorderRadius.circular(24.r),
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
                        child: Text(
                          'ابدأ الآن',
                          textAlign: TextAlign.center,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 18,
                            color: const Color(0xFF0A0C1A),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'خطوتك الأخيرة لبدء التجربة',
                      style: MainTextStyle.lightTextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.4),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 48.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
