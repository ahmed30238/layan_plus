import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';

import '../../../core/component/back_button.dart';
import '../../../core/utils/responsive_helper.dart';

class QuizSelectionScreen extends StatefulWidget {
  final String title;

  const QuizSelectionScreen({super.key, required this.title});

  @override
  State<QuizSelectionScreen> createState() => _QuizSelectionScreenState();
}

class _QuizSelectionScreenState extends State<QuizSelectionScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -1),
                  radius: 1.5,
                  colors: [
                    const Color(0xFF1e3a8a).withValues(alpha: 0.6),
                    const Color(0xFF020617),
                  ],
                  stops: const [0.0, 0.5],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -200.h,
            right: -200.w,
            child: Container(
              width: 600.w,
              height: 600.w,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF0f172a).withValues(alpha: 0.8),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.7],
                ),
              ),
            ),
          ),

          // Decorative particles
          Positioned(
            top: 200.h,
            left: 100.w,
            child: _buildParticle(2.w, const Color(0xFF60A5FA), 0.2),
          ),
          Positioned(
            top: 600.h,
            right: 100.w,
            child: _buildParticle(1.w, const Color(0xFFFBBF24), 0.3),
          ),
          Positioned(
            bottom: 200.h,
            left: 40.w,
            child: _buildParticle(3.w, const Color(0xFFA78BFA), 0.1),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CustomBackButton(),
                ),

                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Header with icon and title
                          AnimatedBuilder(
                            animation: _floatAnimation,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _floatAnimation.value),
                                child: child,
                              );
                            },
                            child: Column(
                              children: [
                                _buildHeaderIcon(),
                                SizedBox(height: 16.h),
                                Text(
                                  widget.title,
                                  style: TextStyle(
                                    fontSize: 28.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    fontFamily: 'Cairo',
                                    height: 1.2,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  'اختبر معلوماتك في قصص الأنبياء بخيارات متعددة.',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF94A3B8),
                                    fontFamily: 'Cairo',
                                    height: 1.5,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 40.h),

                          // Game mode buttons
                          _buildGameModeButton(
                            icon: Icons.groups_rounded,
                            title: 'لعب عائلي',
                            subtitle: 'من سيجمع نقاطاً أكثر؟',
                            accentColor: const Color(0xFF00B0FF),
                            onTap: () {
                              // Handle family mode
                            },
                          ),
                          SizedBox(height: 20.h),
                          _buildGameModeButton(
                            icon: Icons.person_rounded,
                            title: 'لعب فردي',
                            subtitle: 'تحدَّ نفسك واجمع النقاط',
                            accentColor: const Color(0xFFFFB300),
                            onTap: () {
                              if (widget.title == "مسابقة الأنبياء") {
                                context.push(RoutePaths.quizScreen);
                              } else if (widget.title == "وصل الكلمة") {
                                context.push(RoutePaths.wordGameView);
                              } else if (widget.title == "ذاكرة التاريخ"){
                                context.push(RoutePaths.triviaGame);

                              } else {

                                context.push(RoutePaths.wheelOfLuck);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticle(double size, Color color, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: opacity),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: opacity * 0.5),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon() {
    return Container(
      width: 80.w,
      height: 80.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.1),
            Colors.white.withValues(alpha: 0.05),
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1e3a8a).withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: const Color(0xFFFFB300).withValues(alpha: 0.2),
          ),
          child: Icon(
            Icons.quiz_rounded,
            size: 28.sp,
            color: const Color(0xFFFFB300),
          ),
        ),
      ),
    );
  }

  Widget _buildGameModeButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color accentColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        splashColor: accentColor.withValues(alpha: 0.1),
        highlightColor: accentColor.withValues(alpha: 0.05),
        child: Container(
          width: double.infinity,
          height: 192.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF1e293b).withValues(alpha: 0.6),
                const Color(0xFF0f172a).withValues(alpha: 0.4),
              ],
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 30,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 56.w,
                  height: 56.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF1e293b).withValues(alpha: 0.5),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.05),
                      width: 1,
                    ),
                  ),
                  child: Icon(icon, size: 28.sp, color: accentColor),
                ),
                SizedBox(height: 16.h),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w300,
                    color: const Color(0xFF94A3B8),
                    fontFamily: 'Cairo',
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
