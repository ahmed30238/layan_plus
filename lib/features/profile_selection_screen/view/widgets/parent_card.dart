import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';

import 'glass_card.dart';

class ParentCard extends StatelessWidget {
  const ParentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {
        context.push(RoutePaths.loginScreen);
      },
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            // Icon
            Container(
              width: 112.w,
              height: 112.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1.w,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10.r,
                    spreadRadius: -5.r,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.groups,
                size: 50.sp,
                color: const Color(0xFFD1D5DB),
              ),
            ),
            SizedBox(height: 16.h),

            // Title
            Text(
              'ولي الأمر',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'لوحة التحكم',
              style: TextStyle(
                color: const Color(0xFF9CA3AF),
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 16.h),

            // Password Required Badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.2),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1.w,
                ),
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                'يتطلب كلمة مرور',
                style: TextStyle(
                  color: const Color(0xFFD1D5DB),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
