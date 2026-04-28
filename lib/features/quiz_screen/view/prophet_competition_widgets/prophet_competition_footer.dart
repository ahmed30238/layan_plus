import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/text_styles.dart';

import '../../view_model/quiz_cubit.dart';

class ProphetCompetitionFooter extends StatelessWidget {
  const ProphetCompetitionFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();

    final isAnswerSelected = cubit.selectedAnswerIndex != null;
    final canProceed = cubit.isAnswerSubmitted;

    return Padding(
      padding: EdgeInsets.all(24.w),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: !isAnswerSelected
              ? null
              : () {
                  if (canProceed) {
                    cubit.nextQuestion();
                  } else {
                    cubit.submitAnswer();
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: isAnswerSelected
                ? Colors.white
                : Colors.white.withValues(alpha: 0.3),
            foregroundColor: const Color(0xFF111827),
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            elevation: isAnswerSelected ? 10 : 0,
            shadowColor: Colors.white.withValues(alpha: 0.2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                canProceed ? 'السؤال التالي' : 'تأكيد الإجابة',
                style: MainTextStyle.boldTextStyle(fontSize: 18),
              ),
              SizedBox(width: 12.w),
              Icon(canProceed ? Icons.arrow_back : Icons.check, size: 24.sp),
            ],
          ),
        ),
      ),
    );
  }
}
