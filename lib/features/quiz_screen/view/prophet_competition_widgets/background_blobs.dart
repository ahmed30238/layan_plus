import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackgroundBlobs extends StatelessWidget {
  const BackgroundBlobs({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Top left blue blob
        Positioned(
          top: -50.h,
          left: -100.w,
          child: Container(
            width: 500.w,
            height: 500.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF3B82F6).withValues(alpha: 0.2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.2),
                  blurRadius: 100.r,
                  spreadRadius: 50.r,
                ),
              ],
            ),
          ),
        ),

        // Bottom right purple blob
        Positioned(
          bottom: -50.h,
          right: -100.w,
          child: Container(
            width: 600.w,
            height: 600.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF9333EA).withValues(alpha: 0.1),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF9333EA).withValues(alpha: 0.1),
                  blurRadius: 100.r,
                  spreadRadius: 50.r,
                ),
              ],
            ),
          ),
        ),

        // Center cyan blob
        Positioned(
          top: MediaQuery.of(context).size.height * 0.4,
          left: MediaQuery.of(context).size.width * 0.25,
          child: Container(
            width: 300.w,
            height: 300.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF06B6D4).withValues(alpha: 0.1),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF06B6D4).withValues(alpha: 0.1),
                  blurRadius: 80.r,
                  spreadRadius: 40.r,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
