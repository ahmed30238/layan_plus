 import 'package:flutter/material.dart';
 import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:layan_plus/core/lang/app_localizations.dart';

class QuizResultsScreen extends StatefulWidget {
  const QuizResultsScreen({super.key});

  @override
  State<QuizResultsScreen> createState() => _QuizResultsScreenState();
}

class _QuizResultsScreenState extends State<QuizResultsScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _driftController;
  late AnimationController _pulseController;
  late AnimationController _bounceController;
  late AnimationController _popController;

  late Animation<double> _floatAnimation;
  late Animation<Offset> _driftAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _popAnimation;

  @override
  void initState() {
    super.initState();

    // Float animation (4 seconds)
    _floatController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: 0, end: -15).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // Drift animation (10 seconds)
    _driftController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat(reverse: true);
    _driftAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(15, -15)).animate(
          CurvedAnimation(parent: _driftController, curve: Curves.easeInOut),
        );

    // Pulse animation (2 seconds)
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.3, end: 0.4).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Bounce animation (1 second)
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    _bounceAnimation = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );

    // Pop-in animation (0.6 seconds, once)
    _popController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _popAnimation = CurvedAnimation(
      parent: _popController,
      curve: Curves.elasticOut,
    );
    _popController.forward();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _driftController.dispose();
    _pulseController.dispose();
    _bounceController.dispose();
    _popController.dispose();
    super.dispose();
  }

   @override
   Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: const Color(0xFF111827),
      body: Center(
        child: Container(
          width: 400.w,
          height: 850.h,
          decoration: BoxDecoration(
            color: const Color(0xFF020617), // navy-950
            borderRadius: BorderRadius.circular(40.r),
            border: Border.all(color: const Color(0xFF1F2937), width: 8.w),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 40.r,
                spreadRadius: 5.r,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32.r),
            child: Stack(
              children: [
                // Background effects
                _buildBackgroundEffects(),

                // Main content
                Column(
                  children: [
                    _buildStatusBar(),
                    _buildHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 8.h,
                        ),
                        child: Column(
                          children: [
                            _buildTrophySection(),
                            _buildTitleSection(),
                            _buildResultsCard(),
                          ],
                        ),
                      ),
                    ),
                    _buildBottomSheet(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundEffects() {
    return Stack(
      children: [
        // Gradient overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF1E3A8A).withValues(alpha: 0.2), // blue-900/20
                const Color(0xFF020617), // navy-950
                const Color(0xFF020617),
              ],
            ),
          ),
        ),

        // Animated blur circles
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Positioned(
              top: -20.h,
              left: -80.w,
              child: Container(
                width: 350.w,
                height: 350.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(
                    0xFF2563EB,
                  ).withValues(alpha: _pulseAnimation.value),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(
                        0xFF2563EB,
                      ).withValues(alpha: _pulseAnimation.value),
                      blurRadius: 90.r,
                      spreadRadius: 20.r,
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        AnimatedBuilder(
          animation: _driftAnimation,
          builder: (context, child) {
            return Positioned(
              top: 255.h + _driftAnimation.value.dy,
              right: -120.w + _driftAnimation.value.dx,
              child: Container(
                width: 300.w,
                height: 300.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF9333EA).withValues(alpha: 0.2),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF9333EA).withValues(alpha: 0.2),
                      blurRadius: 80.r,
                      spreadRadius: 15.r,
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        Positioned(
          bottom: 170.h,
          left: 40.w,
          child: Container(
            width: 250.w,
            height: 250.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF4F46E5).withValues(alpha: 0.2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4F46E5).withValues(alpha: 0.2),
                  blurRadius: 70.r,
                  spreadRadius: 10.r,
                ),
              ],
            ),
          ),
        ),

        // Floating decorative elements
        _buildFloatingDecoration(
          top: 40.h,
          left: 40.w,
          color: const Color(0xFFF87171),
          size: 3.r,
          delay: 100,
        ),
        _buildFloatingDecoration(
          top: 80.h,
          right: 80.w,
          color: const Color(0xFF60A5FA),
          size: 2.r,
          delay: 0,
          isRectangle: true,
        ),
        AnimatedBuilder(
          animation: _floatAnimation,
          builder: (context, child) {
            return Positioned(
              top: 127.5.h + _floatAnimation.value,
              left: 120.w,
              child: Transform.rotate(
                angle: 0.2,
                child: Container(
                  width: 4.r,
                  height: 4.r,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFACC15),
                    borderRadius: BorderRadius.circular(1.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFACC15).withValues(alpha: 0.5),
                        blurRadius: 10.r,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        _buildFloatingDecoration(
          top: 42.5.h,
          right: 40.w,
          color: const Color(0xFF4ADE80),
          size: 3.r,
          delay: 700,
        ),
      ],
    );
  }

  Widget _buildFloatingDecoration({
    required double top,
    double? left,
    double? right,
    required Color color,
    required double size,
    required int delay,
    bool isRectangle = false,
  }) {
    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        return Positioned(
          top: top + _bounceAnimation.value,
          left: left,
          right: right,
          child: Container(
            width: size,
            height: isRectangle ? size * 3 : size,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.8),
              shape: isRectangle ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: isRectangle
                  ? BorderRadius.circular(size / 4)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.5),
                  blurRadius: 10.r,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '9:41',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.signal_cellular_alt,
                color: Colors.white.withValues(alpha: 0.9),
                size: 14.sp,
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.wifi,
                color: Colors.white.withValues(alpha: 0.9),
                size: 14.sp,
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.battery_full,
                color: Colors.white.withValues(alpha: 0.9),
                size: 14.sp,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildGlassButton(
            icon: Icons.close,
            onTap: () => Navigator.of(context).pop(),
          ),
          Text(
            'مسابقة الأنبياء',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(width: 40.w),
        ],
      ),
    );
  }

  Widget _buildGlassButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 20.sp),
      ),
    );
  }

  Widget _buildTrophySection() {
    return Container(
      margin: EdgeInsets.only(top: 8.h, bottom: 16.h),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow effect
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Container(
                width: 160.w,
                height: 160.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(
                        0xFFFBBF24,
                      ).withValues(alpha: _pulseAnimation.value - 0.1),
                      blurRadius: 120.r,
                      spreadRadius: 20.r,
                    ),
                  ],
                ),
              );
            },
          ),

          // Trophy with pop animation
          ScaleTransition(
            scale: _popAnimation,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.emoji_events,
                  size: 140.sp,
                  color: const Color(0xFFFBBF24),
                  shadows: [
                    Shadow(
                      color: const Color(0xFFFBBF24).withValues(alpha: 0.6),
                      blurRadius: 30.r,
                    ),
                  ],
                ),
                // Star decorations
                _buildBouncingStar(
                  top: -8.h,
                  right: 8.w,
                  size: 40.sp,
                  delay: 200,
                ),
                _buildBouncingStar(
                  bottom: 16.h,
                  left: -16.w,
                  size: 30.sp,
                  delay: 500,
                ),
                _buildBouncingStar(
                  top: 40.h,
                  left: -24.w,
                  size: 20.sp,
                  delay: 700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBouncingStar({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double size,
    required int delay,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: AnimatedBuilder(
        animation: _bounceAnimation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _bounceAnimation.value),
            child: Icon(
              Icons.star,
              size: size,
              color: const Color(0xFFFEF3C7),
              shadows: [
                Shadow(color: const Color(0xFFFEF3C7), blurRadius: 10.r),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitleSection() {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value / 2),
          child: Container(
            margin: EdgeInsets.only(bottom: 32.h),
            child: Column(
              children: [
                Text(
                  'أحسنت!',
                  style: TextStyle(
                    fontSize: 48.sp,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        offset: const Offset(0, 4),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'لقد أتممت الاختبار بنجاح',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFFBFDBFE).withValues(alpha: 0.9),
                    shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildResultsCard() {
    final loc = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 32.h),
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(32.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 32.r,
          ),
        ],
      ),
      child: Column(
        children: [
           // Score section
           _buildResultRow(
             icon: Icons.assignment_turned_in,
             iconColor: const Color(0xFF60A5FA),
             iconBg: const Color(0xFF3B82F6).withValues(alpha: 0.2),
             label: loc.quizResultTitle,
             title: loc.quizCorrectQuestions,
             value: '10',
             maxValue: '/ 10',
           ),
          Container(
            height: 1,
            margin: EdgeInsets.symmetric(vertical: 24.h),
            color: Colors.white.withValues(alpha: 0.1),
          ),
           // Coins section
           _buildCoinsRow(context),
        ],
      ),
    );
  }

  Widget _buildResultRow({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required String title,
    required String value,
    required String maxValue,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: iconColor.withValues(alpha: 0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: iconColor.withValues(alpha: 0.2),
                    blurRadius: 15.r,
                  ),
                ],
              ),
              child: Icon(icon, color: iconColor, size: 24.sp),
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFBFDBFE).withValues(alpha: 0.7),
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              maxValue,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFBFDBFE).withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

   Widget _buildCoinsRow(BuildContext context) {
     return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: const Color(0xFFFBBF24).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: const Color(0xFFFBBF24).withValues(alpha: 0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFBBF24).withValues(alpha: 0.2),
                    blurRadius: 15.r,
                  ),
                ],
              ),
              child: Icon(
                Icons.monetization_on,
                color: const Color(0xFFFBBF24),
                size: 24.sp,
              ),
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'المكافأة',
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFBFDBFE).withValues(alpha: 0.7),
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'عملات مكتسبة',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFBBF24).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: const Color(0xFFFBBF24).withValues(alpha: 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFBBF24).withValues(alpha: 0.1),
                blurRadius: 10.r,
                spreadRadius: -2.r,
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                '+50',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFFCD34D),
                ),
              ),
              SizedBox(width: 4.w),
              Icon(Icons.toll, color: const Color(0xFFFCD34D), size: 18.sp),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40.r),
          topRight: Radius.circular(40.r),
        ),
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 40.r,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildPrimaryButton(),
          SizedBox(height: 16.h),
          _buildSecondaryButton(),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return InkWell(
      onTap: () {
        // Replay action
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFF3B82F6).withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: const Color(0xFF93C5FD).withValues(alpha: 0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2563EB).withValues(alpha: 0.3),
              blurRadius: 15.r,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.replay, color: Colors.white, size: 24.sp),
            SizedBox(width: 8.w),
            Text(
              'إعادة اللعب',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    offset: const Offset(0, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return InkWell(
      onTap: () {
        // Return to main screen
      },
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            'العودة للساحة',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
