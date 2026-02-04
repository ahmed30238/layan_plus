import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../view_model/quiz_cubit.dart';
import '../view_model/quiz_state.dart';

// class ProphetsQuestionCompetitionView extends StatelessWidget {
//   const ProphetsQuestionCompetitionView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => QuizCubit()..startQuiz(),
//       child: const QuizScreenView(),
//     );
//   }
// }

class ProphetsQuestionCompetitionView extends StatelessWidget {
  const ProphetsQuestionCompetitionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF050B14),
        body: BlocBuilder<QuizCubit, QuizState>(
          builder: (context, state) {
            if (state is QuizLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF3B82F6)),
              );
            }

            if (state is QuizError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
                    SizedBox(height: 16.h),
                    Text(
                      'حدث خطأ أثناء تحميل الأسئلة',
                      style: TextStyle(fontSize: 18.sp, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    ElevatedButton(
                      onPressed: () => context.read<QuizCubit>().startQuiz(),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }

            if (state is QuizResultState) {
              return const _QuizResultView();
            }

            if (state is QuizQuestionState) {
              return const _QuizQuestionView();
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _QuizQuestionView extends StatelessWidget {
  const _QuizQuestionView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();

    return Stack(
      children: [
        // Background gradient blobs
        _buildBackgroundBlobs(context),

        // Main content
        SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(context, cubit),

              // Main content area
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 40.h),
                        // Question card
                        BlocBuilder<QuizCubit, QuizState>(
                          builder: (context, state) {
                            return _buildQuestionCard(cubit);
                          },
                        ),

                        SizedBox(height: 32.h),

                        // Answer options grid
                        BlocBuilder<QuizCubit, QuizState>(
                          builder: (context, state) {
                            return _buildAnswerGrid(context, cubit);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Footer button
              BlocBuilder<QuizCubit, QuizState>(
                builder: (context, state) {
                  return _buildFooter(context, cubit);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBackgroundBlobs(BuildContext context) {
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

  Widget _buildHeader(BuildContext context, QuizCubit cubit) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 48.h, 24.w, 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              _showExitDialog(context);
            },
            child: Row(
              children: [
                Transform.rotate(
                  angle: 3.14159,
                  child: Icon(
                    Icons.logout,
                    size: 24.sp,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  'خروج',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),

          // Score (center)
          Column(
            children: [
              Text(
                'النقاط',
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF9CA3AF),
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 4.h),
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFACC15).withValues(alpha: 0.3),
                      blurRadius: 10.r,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),
                child: Text(
                  cubit.score.toString(),
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFFACC15),
                  ),
                ),
              ),
            ],
          ),

          // Question counter (right side in RTL)
          _buildGlassPanel(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                children: [
                  Text(
                    'سؤال',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: (cubit.currentQuestionIndex + 1).toString(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF3B82F6),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        TextSpan(
                          text: ' / ',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFF6B7280),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        TextSpan(
                          text: cubit.totalQuestions.toString(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF3B82F6),
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: const Color(0xFF1F2937),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Text(
            'تأكيد الخروج',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'هل أنت متأكد من الخروج؟ سيتم فقدان تقدمك الحالي.',
            style: TextStyle(color: const Color(0xFF9CA3AF), fontSize: 16.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'إلغاء',
                style: TextStyle(
                  color: const Color(0xFF9CA3AF),
                  fontSize: 16.sp,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'خروج',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(QuizCubit cubit) {
    return _buildGlassPanel(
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

  Widget _buildAnswerGrid(BuildContext context, QuizCubit cubit) {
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

        return _buildAnswerButton(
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

  Widget _buildAnswerButton({
    required String name,
    required String subtitle,
    required bool isCorrect,
    required bool isSelected,
    required bool showCorrectAnswer,
    required VoidCallback? onTap,
  }) {
    // تحديد اللون بناءً على الحالة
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

  Widget _buildFooter(BuildContext context, QuizCubit cubit) {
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
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w900),
              ),
              SizedBox(width: 12.w),
              Icon(canProceed ? Icons.arrow_back : Icons.check, size: 24.sp),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassPanel({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.37),
                blurRadius: 32.r,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

// شاشة النتيجة النهائية
class _QuizResultView extends StatelessWidget {
  const _QuizResultView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();

    return Stack(
      children: [
        _buildBackgroundBlobs(context),
        SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Trophy icon
                  Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.05),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFACC15).withValues(alpha: 0.3),
                          blurRadius: 30.r,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.emoji_events,
                      size: 60.sp,
                      color: const Color(0xFFFACC15),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Result card
                  _buildGlassPanel(
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(32.w),
                      child: Column(
                        children: [
                          Text(
                            'نتيجتك النهائية',
                            style: TextStyle(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 24.h),

                          // Total score
                          Text(
                            '${cubit.score}',
                            style: TextStyle(
                              fontSize: 64.sp,
                              fontWeight: FontWeight.w900,
                              color: const Color(0xFFFACC15),
                              shadows: [
                                Shadow(
                                  color: const Color(
                                    0xFFFACC15,
                                  ).withValues(alpha: 0.5),
                                  blurRadius: 20.r,
                                ),
                              ],
                            ),
                          ),

                          Text(
                            'نقطة',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),

                          SizedBox(height: 32.h),

                          // Statistics
                          _buildStatRow(
                            'الإجابات الصحيحة',
                            '${cubit.correctAnswersCount}',
                            const Color(0xFF10B981),
                          ),
                          SizedBox(height: 16.h),
                          _buildStatRow(
                            'الإجابات الخاطئة',
                            '${cubit.wrongAnswersCount}',
                            const Color(0xFFEF4444),
                          ),
                          SizedBox(height: 16.h),
                          _buildStatRow(
                            'النسبة المئوية',
                            '${cubit.percentage.toStringAsFixed(0)}%',
                            const Color(0xFF3B82F6),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => cubit.restartQuiz(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3B82F6),
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.replay, size: 24.sp),
                              SizedBox(width: 8.w),
                              Text(
                                'إعادة الكويز',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => context.pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white.withValues(
                              alpha: 0.1,
                            ),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Transform.rotate(
                                angle: 3.14159,
                                child: Icon(Icons.logout, size: 24.sp),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                'خروج',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackgroundBlobs(BuildContext context) {
    return Stack(
      children: [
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
      ],
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF9CA3AF),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildGlassPanel({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.37),
                blurRadius: 32.r,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
