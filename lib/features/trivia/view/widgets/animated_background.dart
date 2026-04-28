import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late AnimationController _controller3;

  @override
  void initState() {
    super.initState();

    _controller1 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();

    _controller2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();

    _controller3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();

    // Add delays to controllers
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) _controller2.repeat();
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) _controller3.repeat();
    });
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Blob 1 - Top right
        AnimatedBuilder(
          animation: _controller1,
          builder: (context, child) {
            return Positioned(
              top: -50.h + (30 * _controller1.value).h,
              right: -50.w + (30 * _controller1.value).w,
              child: Container(
                width: 500.w,
                height: 500.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF1e3a8a).withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        // Blob 2 - Middle left
        AnimatedBuilder(
          animation: _controller2,
          builder: (context, child) {
            return Positioned(
              top:
                  MediaQuery.of(context).size.height * 0.4 +
                  (20 * _controller2.value).h,
              left: -50.w - (20 * _controller2.value).w,
              child: Container(
                width: 400.w,
                height: 400.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF312e81).withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        // Blob 3 - Bottom right
        AnimatedBuilder(
          animation: _controller3,
          builder: (context, child) {
            return Positioned(
              bottom: -100.h + (30 * _controller3.value).h,
              right:
                  MediaQuery.of(context).size.width * 0.2 -
                  (30 * _controller3.value).w,
              child: Container(
                width: 600.w,
                height: 600.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF0f172a).withValues(alpha: 0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
