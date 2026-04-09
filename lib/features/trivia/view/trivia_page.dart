import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/trivia/view/results_page.dart';
import 'package:layan_plus/features/trivia/view_model/trivia_cubit.dart';
import 'package:layan_plus/features/trivia/view_model/trivia_state.dart';

import '../../../core/component/back_button.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/spacing.dart';
import '../../parent_dashboard/view/parent_dashboard_view.dart';
import 'widgets/animated_background.dart';
import 'widgets/glass_container.dart';

class TriviaPage extends StatelessWidget {
  const TriviaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: BlocListener<TriviaCubit, TriviaState>(
          listener: (context, state) {
            if (state is TriviaCompleted) {
              final cubit = context.read<TriviaCubit>();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => BlocProvider.value(
                    value: cubit,
                    child: ResultsPage(totalPoints: cubit.totalPoints),
                  ),
                ),
              );
            }
          },
          child: Stack(
            children: [
              // Animated background blobs
              const AnimatedBackground(),

              // Main content
              SafeArea(
                child: Column(
                  children: [
                    // Header
                    _buildHeader(context),

                    // Main content area
                    Expanded(
                      child: BlocBuilder<TriviaCubit, TriviaState>(
                        builder: (context, state) {
                          final cubit = context.read<TriviaCubit>();
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 48).w,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Points display
                                _buildPointsDisplay(cubit.totalPoints),

                                SizedBox(height: ResponsiveHelper.getResponsiveValue(context, mobile: 48, tablet: 64).h),

                                // Question card
                                _buildQuestionCard(context, cubit),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return BlocBuilder<TriviaCubit, TriviaState>(
      builder: (context, state) {
        final cubit = context.read<TriviaCubit>();
        return Padding(
          padding: EdgeInsets.all(24.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Question counter
              GlassContainer(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                borderRadius: 100.r,
                child: Text(
                  '${cubit.currentQuestion} / ${cubit.totalQuestions}',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    letterSpacing: 2,
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ),

              CustomBackButton()
            ],
          ),
        );
      },
    );
  }

  Widget _buildPointsDisplay(int points) {
    return Column(
      children: [
        Text(
          'النقاط',
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          '$points',
          style: TextStyle(
            fontSize: 48.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFFFBBF24),
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.3),
                offset: const Offset(0, 4),
                blurRadius: 8,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionCard(BuildContext context, TriviaCubit cubit) {
    return GestureDetector(
      onTap: () {
        if (!cubit.isCardFlipped) {
          cubit.flipCard();
        }
      },
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        tween: Tween<double>(begin: 0, end: cubit.isCardFlipped ? pi : 0),
        builder: (context, value, child) {
          final isFront = value < pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(value),
            child: isFront
                ? _buildQuestionFace(cubit)
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(pi),
                    child: _buildAnswerFace(context, cubit),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildQuestionFace(TriviaCubit cubit) {
    return GlassCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF10B981).withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              Icons.question_mark_rounded,
              color: Colors.white,
              size: 32.sp,
            ),
          ),

          SizedBox(height: 32.h),

          // Question text
          Text(
            cubit.questionText,
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 32.h),

          // Instruction
          Text(
            'اضغط للقلب',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerFace(BuildContext context, TriviaCubit cubit) {
    return GlassCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Answer text
          Text(
            cubit.answerText,
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF10B981),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 40.h),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  text: 'عرفتها',
                  color: const Color(0xFF10B981),
                  onTap: () => cubit.answerKnown(),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: _buildActionButton(
                  text: 'لم أعرفها',
                  color: Colors.red[400]!,
                  onTap: () => cubit.answerUnknown(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
