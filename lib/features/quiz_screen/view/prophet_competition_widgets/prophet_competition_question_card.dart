import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../view_model/quiz_cubit.dart';
import 'glass_panel.dart';
class ProphetCompetitionQuestionCard extends StatelessWidget {
  const ProphetCompetitionQuestionCard({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    return GlassPanel(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(32.w),
        child: Column(
          children: [
            // Icon
            Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withValues(alpha: 0.3),
                    blurRadius: 15.r,
                  ),
                ],
              ),
              child: Icon(
                Icons.help_outline,
                size: 30.sp,
                color: const Color(0xFF3B82F6),
              ),
            ),

            SizedBox(height: 24.h),

            // Question text
            Text(
              cubit.currentQuestion.text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.5,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4.r,
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            // Subtitle
            Text(
              'اختر الإجابة الصحيحة من الخيارات أدناه',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
