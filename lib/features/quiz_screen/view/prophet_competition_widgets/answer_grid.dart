import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/answer_btn.dart';

import '../../view_model/quiz_cubit.dart';

class AnswerGrid extends StatelessWidget {
  const AnswerGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    final answers = cubit.currentQuestion.answers;
    final correctAnswerIndex = cubit.currentQuestion.correctAnswerIndex;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1.2,
      ),
      itemCount: answers.length,
      itemBuilder: (context, index) {
        final answer = answers[index];
        final isSelected = index == cubit.selectedAnswerIndex;
        final isCorrect = index == correctAnswerIndex;
        final showCorrectAnswer = cubit.isAnswerSubmitted;

        return AnswerBtn(
          name: answer.name,
          subtitle: answer.subtitle,
          isCorrect: isCorrect,
          isSelected: isSelected,
          showCorrectAnswer: showCorrectAnswer,
          onTap: cubit.isAnswerSubmitted
              ? null
              : () => cubit.selectAnswer(index),
        );
      },
    );
  }
}
