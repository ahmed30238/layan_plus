import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

import 'glass_card.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {
        context.push(RoutePaths.pinEntryScreen);
      },
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            // Avatar
            Container(
              width: 112.w,
              height: 112.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                  width: 3.w,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 20.r,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipOval(
                child: SafeNetworkImage(
                  url:
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBx8aTP4o40QD6Bv9tAFL-nGN4K6Av9Q7jL5N-LoY8vgwOweFbbzTjdEMj_236s5GTnpNJ7XGlqHk2Ya4Ct6B9NEhbJ4baiNtv2wJ2V5wjTzp1vLOM1cBPelSNKm3GlX6EfDN4ptME3VxAOPi3h6tfZ7jyOrIMUH8yXv9E9-namC3YJJ1Dl8TbI_B31j7mmBinJEe0NZX7NlKl4qoxu-MQoac4raeudqLivUo4yClRHxsbfDGGcmxddJEJjeHOYdreW78PLoek',
                  fit: BoxFit.cover,
                  customPlaceholder: Container(
                    color: const Color(0xFFFFEDD5),
                    child: const Icon(
                      Icons.person,
                      size: 56,
                      color: Colors.orange,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Name
            Text(
              'طالب',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'زيد أحمد',
              style: TextStyle(
                color: const Color(0xFFFFC107),
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    offset: const Offset(0, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            // Login Button
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                    blurRadius: 15.r,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Material(
                color: const Color(0xFFFFC107),
                borderRadius: BorderRadius.circular(12.r),
                child: InkWell(
                  onTap: () {
                    context.push(RoutePaths.pinEntryScreen);
                  },
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 32.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: const Color(0xFFFDE68A).withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.lock, size: 16.sp, color: Colors.black),
                        SizedBox(width: 8.w),
                        Text(
                          'رمز الدخول',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
