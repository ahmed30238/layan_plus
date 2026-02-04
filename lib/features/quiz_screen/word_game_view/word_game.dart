import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/quiz_screen/word_game_view/widgets/glass_button.dart';
import 'package:layan_plus/features/quiz_screen/word_game_view/widgets/glass_card.dart';

import '../../../core/component/back_button.dart';
import '../view_model/word_game_cubit.dart';
import '../view_model/word_game_state.dart';

class WordGameView extends StatelessWidget {
  const WordGameView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topRight,
                radius: 1.5,
                colors: [Color(0xFF0A1A3A), Color(0xFF020C1F)],
              ),
            ),
          ),
          // Blur circles
          Positioned(
            top: MediaQuery.of(context).size.height * 0.25,
            right: -80.w,
            child: Container(
              width: 320.w,
              height: 320.h,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.1),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: MediaQuery.of(context).size.height * 0.25,
            left: -80.w,
            child: Container(
              width: 256.w,
              height: 256.h,
              decoration: BoxDecoration(
                color: const Color(0xFFFFB800).withValues(alpha: 0.05),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB800).withValues(alpha: 0.05),
                    blurRadius: 80,
                    spreadRadius: 40,
                  ),
                ],
              ),
            ),
          ),
          // Main content
          SafeArea(
            child: BlocBuilder<WordGameCubit, WordGameState>(
              builder: (context, state) {
                final cubit = context.read<WordGameCubit>();
                return Column(
                  children: [
                    // Header
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 24.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          WordGameGlassCard(
                            borderRadius: BorderRadius.circular(100),
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 8.h,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  '${cubit.totalQuestions} /',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.6),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  '${cubit.correctAnswers}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CustomBackButton(),
                        ],
                      ),
                    ),

                    // Main content area
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Score section with bounce animation
                          TweenAnimationBuilder(
                            tween: Tween<double>(begin: 0, end: 1),
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.elasticOut,
                            builder: (context, double value, child) {
                              return Transform.scale(
                                scale: 0.9 + (0.1 * value),
                                child: child,
                              );
                            },
                            child: Column(
                              children: [
                                Text(
                                  'النقاط',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.6),
                                    fontSize: 14.sp,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  '${cubit.totalScore}',
                                  style: TextStyle(
                                    color: const Color(0xFFFFB800),
                                    fontSize: 48.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 48.h),

                          // Game card
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: Stack(
                              children: [
                                // Glow effect
                                Positioned(
                                  top: -40.h,
                                  right: -40.w,
                                  child: Container(
                                    width: 128.w,
                                    height: 128.h,
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFFFB800,
                                      ).withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(
                                            0xFFFFB800,
                                          ).withValues(alpha: 0.1),
                                          blurRadius: 120,
                                          spreadRadius: 60,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Main card
                                WordGameGlassCard(
                                  borderRadius: BorderRadius.circular(24),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 40.w,
                                    vertical: 40.h,
                                  ),
                                  child: Column(
                                    children: [
                                      // Title
                                      RichText(
                                        textDirection: TextDirection.rtl,
                                        text: TextSpan(
                                          style: TextStyle(
                                            fontSize: 24.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                            fontFamily: 'Tajawal',
                                            letterSpacing: 0.5,
                                          ),
                                          children: [
                                            const TextSpan(text: 'صل بين: '),
                                            TextSpan(
                                              text: cubit.getCurrentWord(),
                                              style: const TextStyle(
                                                color: Color(0xFFFFB800),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      SizedBox(height: 32.h),

                                      // Buttons grid
                                      Row(
                                        children: [
                                          // Answer button (left in RTL)
                                          Expanded(
                                            child: WordGameGlassButton(
                                              height: 96.h,
                                              isDashed: !cubit.isAnswerRevealed,
                                              onTap: () {
                                                if (!cubit.isAnswerRevealed) {
                                                  cubit.revealAnswer();
                                                }
                                              },
                                              child: cubit.isAnswerRevealed
                                                  ? Text(
                                                      cubit.getCurrentAnswer(),
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 20.sp,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    )
                                                  : Text(
                                                      '؟؟؟',
                                                      style: TextStyle(
                                                        color: Colors.white
                                                            .withValues(
                                                              alpha: 0.4,
                                                            ),
                                                        fontSize: 20.sp,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        letterSpacing: 4,
                                                      ),
                                                    ),
                                            ),
                                          ),

                                          SizedBox(width: 16.w),

                                          Expanded(
                                            child: WordGameGlassButton(
                                              height: 96.h,
                                              isActive: true,
                                              child: Text(
                                                cubit.getCurrentWord(),
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 20.sp,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Footer button
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 32.w,
                        vertical: 32.h,
                      ),
                      child: GestureDetector(
                        onTapDown: (_) {},
                        onTapUp: (_) {
                          if (cubit.isAnswerRevealed) {
                            cubit.nextQuestion();
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          height: 64.h,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFB800),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFFFFB800,
                                ).withValues(alpha: 0.3),
                                blurRadius: 30,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'التالي',
                                style: TextStyle(
                                  color: const Color(0xFF020C1F),
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Icon(
                                Icons.arrow_back,
                                color: const Color(0xFF020C1F),
                                size: 24.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
