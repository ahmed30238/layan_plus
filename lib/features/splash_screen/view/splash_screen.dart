import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'dart:ui';

import 'package:layan_plus/core/images/images.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

import '../../../core/utils/cach_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Wait for 2 seconds to show splash screen
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Check if it's first time
    final isFirstTime = CacheHelper.isFirstTime;

    if (isFirstTime) {
      // Navigate to onboarding
      context.go(RoutePaths.onBoardingScreen);
    } else {
      // Navigate to main layout
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0B1E),
      body: Stack(
        children: [
          Positioned(
            top: -MediaQuery.of(context).size.height * 0.1,
            left: -MediaQuery.of(context).size.width * 0.1,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.6,
              height: MediaQuery.of(context).size.width * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF9333EA).withValues(alpha: 0.4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF9333EA).withValues(alpha: 0.4),
                    blurRadius: 80.r,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -MediaQuery.of(context).size.height * 0.1,
            right: -MediaQuery.of(context).size.width * 0.1,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.7,
              height: MediaQuery.of(context).size.width * 0.7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF14B8A6).withValues(alpha: 0.4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF14B8A6).withValues(alpha: 0.4),
                    blurRadius: 80.r,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.2,
            right: MediaQuery.of(context).size.width * 0.1,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.4,
              height: MediaQuery.of(context).size.width * 0.4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF4D125).withValues(alpha: 0.08),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFF4D125).withValues(alpha: 0.08),
                    blurRadius: 80.r,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
          ),

          // Background Pattern Overlay
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: SafeNetworkImage(
                url:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuCu4Lkyffur4qvW-dZinR5NJRWuwY-3-3xK-gSlRIg1UVgcpS47nDBcdI5QX4tfwd2oJg7omGTxwcM0aNnf5s-ignnLjDG3O5iEdmfGyqvgpwWWDuoKHPLErIHt1EM8Nto7HlMw0RzLYSuHCO3568uwAlWvECHo-RnNTXZBIey_O_XA7Niwss9_-7YLaYyeT1_pK4D5M7fdI3X4olj7RoiGNqAg0X-T5JmySXrixOoaPhmcHdePXlSlO7xrPBT7caR5B_lEZ7Qk-YQ',
                fit: BoxFit.cover,
                customPlaceholder: Container(),
              ),
            ),
          ),
          // Main Content Area
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 256.w,
                    height: 256.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.05),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 40.r,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withValues(alpha: 0.1),
                                Colors.transparent,
                              ],
                            ),
                          ),
                          child: Image.asset(MyImages.logo()),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: ResponsiveHelper.getResponsiveValue(
                      context,
                      mobile: 48,
                      tablet: 64,
                    ).h,
                  ),

                  // Welcome Message
                  Text(
                    'Welcome to Layan+',
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 20,
                      color: Colors.white.withValues(alpha: 0.9),
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Premium Lifestyle Reimagined',
                    style: MainTextStyle.regularTextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  // Loading indicator
                  SizedBox(
                    width: 32.w,
                    height: 32.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
