import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/answer_grid.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/background_blobs.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/prophet_competition_footer.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/prophet_competition_header.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/prophet_competition_question_card.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';

import '../view_model/quiz_cubit.dart';
import '../view_model/quiz_state.dart';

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
              final loc = AppLocalizations.of(context)!;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64.sp, color: Colors.red),
                    SizedBox(height: 16.h),
                    Text(
                      loc.errorLoadingQuestions,
                      style: MainTextStyle.regularTextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    ElevatedButton(
                      onPressed: () => context.read<QuizCubit>().startQuiz(),
                      child: Text(loc.retry),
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
    return Stack(
      children: [
        // Background gradient blobs
        BackgroundBlobs(),

        // Main content
        SafeArea(
          child: Column(
            children: [
              // Header
              ProphetCompetitionHeader(),

              // Main content area
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 24,
                        tablet: 48,
                      ).w,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: ResponsiveHelper.getResponsiveValue(
                            context,
                            mobile: 40,
                            tablet: 56,
                          ).h,
                        ),
                        // Question card
                        BlocBuilder<QuizCubit, QuizState>(
                          builder: (context, state) {
                            return ProphetCompetitionQuestionCard();
                          },
                        ),

                        SizedBox(height: 32.h),

                        // Answer options grid
                        BlocBuilder<QuizCubit, QuizState>(
                          builder: (context, state) {
                            return AnswerGrid();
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
                  return ProphetCompetitionFooter();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    final loc = AppLocalizations.of(context)!;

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
                            loc.finalScore,
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 28,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 24.h),

                          // Total score
                          Text(
                            '${cubit.score}',
                            style:
                                MainTextStyle.boldTextStyle(
                                  fontSize: 64,
                                  color: const Color(0xFFFACC15),
                                ).copyWith(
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
                            loc.pointsPlural,
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 18,
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),

                          SizedBox(height: 32.h),

                          // Statistics
                          _buildStatRow(
                            loc.correctAnswers,
                            '${cubit.correctAnswersCount}',
                            const Color(0xFF10B981),
                          ),
                          SizedBox(height: 16.h),
                          _buildStatRow(
                            loc.wrongAnswers,
                            '${cubit.wrongAnswersCount}',
                            const Color(0xFFEF4444),
                          ),
                          SizedBox(height: 16.h),
                          _buildStatRow(
                            loc.percentage,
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
                                loc.restartQuiz,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 16,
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
                                loc.exit,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 16,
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
          style: MainTextStyle.mediumTextStyle(
            fontSize: 16,
            color: const Color(0xFF9CA3AF),
          ),
        ),
        Text(
          value,
          style: MainTextStyle.boldTextStyle(fontSize: 20, color: color),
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
