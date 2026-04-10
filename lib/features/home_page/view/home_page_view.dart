import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/home_page/view/widgets/features_section.dart';
import 'package:layan_plus/features/home_page/view/widgets/header.dart';
import 'package:layan_plus/features/home_page/view/widgets/hero_section.dart';

import '../../../core/extensions/num.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/spacing.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);
    
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Header(),
                        HeroSection(),
                        Spacing.verticalL(),
                        FeaturesSection(),
                        SizedBox(height: isTablet ? 180.h : 132.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  const StoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final cardHeight = ResponsiveHelper.getResponsiveValue(context, mobile: 256, tablet: 320);
    final borderRadius = ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 20);
    
    return Container(
      height: cardHeight.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius.r),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://picsum.photos/400/300?random=forest',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF051129).withValues(alpha: 0),
                      const Color(0xFF051129).withValues(alpha: 0.4),
                      const Color(0xFF051129),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 20.h,
              left: 20.w,
              right: 20.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            'قصة تفاعلية',
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 10,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'غابة الأسرار',
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.timer,
                              size: 14.sp,
                              color: Colors.green.shade100,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              '15 دقيقة',
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 11,
                                color: Colors.green.shade100,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              '•',
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 11,
                                color: Colors.green.shade100,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'استكشاف الطبيعة',
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 11,
                                color: Colors.green.shade100,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC600),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC600).withValues(alpha: 0.4),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.play_arrow,
                      size: 28.sp,
                      color: const Color(0xFF051129),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final MaterialColor color;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: color.shade500.withValues(alpha: 0.2),
              border: Border.all(color: color.shade400.withValues(alpha: 0.2)),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20.sp, color: color.shade300),
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: MainTextStyle.boldTextStyle(
              fontSize: 13,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            style: MainTextStyle.regularTextStyle(
              fontSize: 10,
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}



class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isActive)
          Container(
            width: 32.w,
            height: 4.h,
            margin: EdgeInsets.only(bottom: 6.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFC600),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(2.r),
                bottomRight: Radius.circular(2.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFC600).withValues(alpha: 0.8),
                  blurRadius: 15,
                ),
              ],
            ),
          ),
        Icon(
          icon,
          size: 24.sp,
          color: isActive ? const Color(0xFFFFC600) : Colors.grey.shade400,
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          style: isActive
              ? MainTextStyle.boldTextStyle(
                  fontSize: 10,
                  color: const Color(0xFFFFC600),
                )
              : MainTextStyle.mediumTextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade400,
                ),
        ),
      ],
    );
  }
}

class AppColors {
  static const MaterialColor emerald = MaterialColor(0xFF10B981, <int, Color>{
    50: Color(0xFFECFDF5),
    100: Color(0xFFD1FAE5),
    200: Color(0xFFA7F3D0),
    300: Color(0xFF6EE7B7),
    400: Color(0xFF34D399),
    500: Color(0xFF10B981),
    600: Color(0xFF059669),
    700: Color(0xFF047857),
    800: Color(0xFF065F46),
    900: Color(0xFF064E3B),
  });
}
