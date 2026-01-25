import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import 'dart:math' as math;

// void main() {
//   runApp(const WheelOfLuckApp());
// }
//
// class WheelOfLuckApp extends StatelessWidget {
//   const WheelOfLuckApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (context, child) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           theme: ThemeData(
//             fontFamily: 'Tajawal',
//             scaffoldBackgroundColor: const Color(0xFF050F2C),
//           ),
//           home: const WheelOfLuckPage(),
//         );
//       },
//     );
//   }
// }

class WheelOfLuckPage extends StatefulWidget {
  const WheelOfLuckPage({super.key});

  @override
  State<WheelOfLuckPage> createState() => _WheelOfLuckPageState();
}

class _WheelOfLuckPageState extends State<WheelOfLuckPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isSpinning = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    _animation =
        Tween<double>(
          begin: 0,
          end: math.pi * 8 + (math.pi / 4), // 4 full rotations + 45 degrees
        ).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
        );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _spinWheel() {
    if (!_isSpinning) {
      setState(() {
        _isSpinning = true;
      });
      _controller.reset();
      _controller.forward().then((_) {
        setState(() {
          _isSpinning = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Center(
          child: Container(
            width: 375.w,
            height: 812.h,
            decoration: BoxDecoration(
              color: const Color(0xFF0B1D45),
              borderRadius: BorderRadius.circular(48.r),
              border: Border.all(color: const Color(0xFF1A2C5B), width: 8.w),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 40,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40.r),
              child: Stack(
                children: [
                  Column(
                    children: [
                      _buildStatusBar(),
                      _buildHeader(),
                      Expanded(child: _buildMainContent()),
                    ],
                  ),
                  _buildBottomNav(),
                  _buildHomeIndicator(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBar() {
    return Container(
      height: 32.h,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '9:41',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          Row(
            children: [
              _buildStatusIndicator(0.2),
              SizedBox(width: 6.w),
              _buildStatusIndicator(0.2),
              SizedBox(width: 6.w),
              _buildStatusIndicator(0.8),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator(double opacity) {
    return Container(
      width: 16.w,
      height: 16.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildGlassButton(Icons.menu),
              Text(
                'Layan+',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFFC107), width: 2),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://picsum.photos/80/80?random=user',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _buildUserInfoCard(),
        ],
      ),
    );
  }

  Widget _buildGlassButton(IconData icon) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Icon(icon, size: 20.sp, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildUserInfoCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: const Color(0xFF0B1D45).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.37),
                blurRadius: 32,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'المستخدم الحالي',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'زيد (مستكشف)',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                  border: Border.all(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.monetization_on,
                      size: 14.sp,
                      color: const Color(0xFFFFC107),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      '1,250',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return Stack(
      children: [
        // Background gradients
        Positioned(
          top: 80.h,
          right: -50.w,
          child: Container(
            width: 256.w,
            height: 256.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.blue.shade600.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 160.h,
          left: -50.w,
          child: Container(
            width: 256.w,
            height: 256.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.purple.shade600.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Main content
        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 16.h),
                _buildTopBar(),
                SizedBox(height: 32.h),
                _buildPlayerAvatars(),
                SizedBox(height: 40.h),
                _buildWheel(),
                SizedBox(height: 48.h),
                _buildSpinButton(),
                SizedBox(height: 100.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            children: [
              Text(
                'الجولة',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                '|',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                '1 / 4',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Transform.rotate(
              angle: math.pi,
              child: Icon(
                Icons.arrow_back,
                size: 18.sp,
                color: Colors.grey.shade400,
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              'خروج',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade400),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPlayerAvatars() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildPlayerAvatar(
          'بابا',
          'https://picsum.photos/80/80?random=1',
          isActive: false,
        ),
        SizedBox(width: 24.w),
        Transform.translate(
          offset: Offset(0, -5.h),
          child: Transform.scale(
            scale: 1.1,
            child: _buildPlayerAvatar(
              'ليلى',
              'https://picsum.photos/80/80?random=2',
              // true,
              isActive: true,
            ),
          ),
        ),
        SizedBox(width: 24.w),
        _buildPlayerAvatar(
          'زيد',
          'https://picsum.photos/80/80?random=3',
          isActive: false,
        ),
      ],
    );
  }

  Widget _buildPlayerAvatar(
    String name,
    String imageUrl, {
    bool isActive = false,
  }) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: isActive ? 64.w : 56.w,
              height: isActive ? 64.w : 56.w,
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive ? Colors.purple.shade500 : Colors.transparent,
                  width: 2,
                ),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: Colors.purple.shade500.withValues(alpha: 0.4),
                          blurRadius: 15,
                        ),
                      ]
                    : null,
              ),
              child: ClipOval(
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              top: -8.h,
              right: -8.w,
              child: Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFC107),
                  border: Border.all(color: const Color(0xFF0B1D45), width: 2),
                ),
                child: Center(
                  child: Text(
                    '0',
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          name,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive
                ? Colors.purple.shade400
                : Colors.white.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildWheel() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Glow effect
        Container(
          width: 256.w,
          height: 256.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.05),
                blurRadius: 80,
                spreadRadius: 20,
              ),
            ],
          ),
        ),

        // Spinning wheel
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.rotate(angle: _animation.value, child: child);
          },
          child: Container(
            width: 256.w,
            height: 256.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade800, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 40,
                ),
              ],
            ),
            child: CustomPaint(painter: WheelPainter()),
          ),
        ),

        // Center dot
        Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 4,
              ),
            ],
          ),
        ),

        // Pointer at top
        Positioned(
          top: -16.h,
          child: CustomPaint(size: Size(32.w, 32.w), painter: PointerPainter()),
        ),
      ],
    );
  }

  Widget _buildSpinButton() {
    return GestureDetector(
      onTap: _spinWheel,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFFC107),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFC107).withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _controller.value * math.pi * 2,
                  child: child,
                );
              },
              child: Icon(Icons.sync, size: 24.sp, color: Colors.black),
            ),
            SizedBox(width: 8.w),
            Text(
              'أدر العجلة!',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Positioned(
      bottom: 24.h,
      left: 16.w,
      right: 16.w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: 72.h,
            decoration: BoxDecoration(
              color: const Color(0xFF0B1D45).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.37),
                  blurRadius: 32,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.emoji_events, true),
                _buildNavItem(Icons.public, false),
                _buildNavItem(Icons.home, false),
                _buildNavItem(Icons.print, false),
                _buildNavItem(Icons.person, false),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, bool isActive) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFFFC107).withValues(alpha: 0.2)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(
        icon,
        size: 24.sp,
        color: isActive ? const Color(0xFFFFC107) : Colors.grey.shade400,
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Positioned(
      bottom: 8.h,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          width: 128.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade600,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
      ),
    );
  }
}

class WheelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final colors = [
      const Color(0xFFA855F7), // Purple
      const Color(0xFFFBBF24), // Yellow
      const Color(0xFF10B981), // Green
      const Color(0xFF3B82F6), // Blue
    ];

    for (int i = 0; i < 4; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        (i * math.pi / 2),
        math.pi / 2,
        true,
        paint,
      );
    }

    // Draw lines
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      linePaint,
    );

    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFF0F4F8)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width / 2, size.height);
    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);

    // Shadow
    canvas.drawShadow(path, Colors.black, 4, true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
