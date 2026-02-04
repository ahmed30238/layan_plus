import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnswerBtn extends StatelessWidget {
  final String name;
  final String subtitle;
  final bool isCorrect;
  final bool isSelected;
  final bool showCorrectAnswer;
  final VoidCallback? onTap;

  const AnswerBtn({
    super.key,
    required this.name,
    required this.subtitle,
    required this.isCorrect,
    required this.isSelected,
    required this.showCorrectAnswer,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color borderColor;
    List<BoxShadow> boxShadow = [];

    if (showCorrectAnswer && isCorrect) {
      // الإجابة الصحيحة - تظهر باللون الأخضر
      backgroundColor = const Color(0xFF10B981).withValues(alpha: 0.15);
      borderColor = const Color(0xFF10B981).withValues(alpha: 0.4);
      boxShadow = [
        BoxShadow(
          color: const Color(0xFF10B981).withValues(alpha: 0.2),
          blurRadius: 20.r,
        ),
      ];
    } else if (showCorrectAnswer && isSelected && !isCorrect) {
      // الإجابة الخاطئة المختارة - تظهر باللون الأحمر
      backgroundColor = const Color(0xFFEF4444).withValues(alpha: 0.15);
      borderColor = const Color(0xFFEF4444).withValues(alpha: 0.4);
      boxShadow = [
        BoxShadow(
          color: const Color(0xFFEF4444).withValues(alpha: 0.2),
          blurRadius: 20.r,
        ),
      ];
    } else if (isSelected && !showCorrectAnswer) {
      // المختار قبل التأكيد - يظهر باللون الأزرق
      backgroundColor = const Color(0xFF3B82F6).withValues(alpha: 0.15);
      borderColor = const Color(0xFF3B82F6).withValues(alpha: 0.4);
      boxShadow = [
        BoxShadow(
          color: const Color(0xFF3B82F6).withValues(alpha: 0.2),
          blurRadius: 20.r,
        ),
      ];
    } else {
      // الحالة الافتراضية
      backgroundColor = Colors.white.withValues(alpha: 0.05);
      borderColor = Colors.white.withValues(alpha: 0.1);
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: borderColor, width: 1),
          boxShadow: boxShadow,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Stack(
              children: [
                // Check icon for correct answer
                if (showCorrectAnswer && isCorrect)
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),

                // X icon for wrong answer
                if (showCorrectAnswer && isSelected && !isCorrect)
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),

                // Answer content
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: showCorrectAnswer && isCorrect
                              ? const Color(0xFFA7F3D0)
                              : const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
