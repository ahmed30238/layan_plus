import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuizOverlay extends StatefulWidget {
  final VoidCallback onDismiss;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const QuizOverlay({
    super.key,
    required this.onDismiss,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });

  @override
  State<QuizOverlay> createState() => _QuizOverlayState();
}

class _QuizOverlayState extends State<QuizOverlay>
    with SingleTickerProviderStateMixin {
  int? _selectedAnswerIndex;
  bool _hasCheckedAnswer = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _checkAnswer() {
    setState(() {
      _hasCheckedAnswer = true;
    });

    // Automatically dismiss after 2 seconds if correct
    if (_selectedAnswerIndex == widget.correctAnswerIndex) {
      Future.delayed(const Duration(seconds: 2), () {
        _dismissOverlay();
      });
    }
  }

  void _dismissOverlay() {
    _animationController.reverse().then((_) {
      widget.onDismiss();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Stack(
          children: [
            // Backdrop
            Positioned.fill(
              child: GestureDetector(
                onTap: _dismissOverlay,
                child: Container(
                  color: Colors.transparent,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: 20 * _fadeAnimation.value,
                      sigmaY: 20 * _fadeAnimation.value,
                    ),
                    child: Container(
                      color: const Color(
                        0xFF061715,
                      ).withValues(alpha: 0.8 * _fadeAnimation.value),
                    ),
                  ),
                ),
              ),
            ),

            // Quiz Card
            Center(
              child: Opacity(
                opacity: _fadeAnimation.value,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: _buildQuizCard(),
                ),
              ),
            ),

            // Decorative blurred circles
            Positioned(
              top: -100.h * _fadeAnimation.value,
              left: -100.w * _fadeAnimation.value,
              child: Container(
                width: 256.w,
                height: 256.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFACC15).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFACC15).withValues(alpha: 0.15),
                      blurRadius: 100,
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              bottom: -100.h * _fadeAnimation.value,
              right: -100.w * _fadeAnimation.value,
              child: Container(
                width: 256.w,
                height: 256.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFACC15).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFACC15).withValues(alpha: 0.15),
                      blurRadius: 100,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildQuizCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 32.w),
      constraints: BoxConstraints(maxWidth: 400.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: EdgeInsets.all(32.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(40.r),
              border: Border.all(
                color: const Color(0xFFEAB308).withValues(alpha: 0.3),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFEAB308).withValues(alpha: 0.15),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.rotate(
                      angle: 0.785398, // 45 degrees
                      child: Container(
                        width: 56.w,
                        height: 56.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAB308),
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFEAB308,
                              ).withValues(alpha: 0.3),
                              blurRadius: 15,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Icon(
                      Icons.lightbulb,
                      size: 32.sp,
                      color: const Color(0xFF061715),
                    ),
                  ],
                ),

                SizedBox(height: 24.h),

                // Title
                Text(
                  'توقف لحظة! 👋',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 8.h),

                // Subtitle
                Text(
                  'لنراجع ما قرأته للتو قبل المتابعة.',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 32.h),

                // Question
                Text(
                  widget.question,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 32.h),

                // Options
                ...List.generate(
                  widget.options.length,
                  (index) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: _buildOption(index),
                  ),
                ),

                SizedBox(height: 40.h),

                // Check Answer Button
                _buildCheckButton(),

                SizedBox(height: 32.h),

                // Skip Button
                GestureDetector(
                  onTap: _dismissOverlay,
                  child: Text(
                    'تخطي هذا السؤال (سيتم احتساب 0 نقاط)',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.white.withValues(alpha: 0.4),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOption(int index) {
    final bool isSelected = _selectedAnswerIndex == index;
    final bool isCorrect = index == widget.correctAnswerIndex;
    final bool showFeedback = _hasCheckedAnswer;

    Color borderColor = Colors.white.withValues(alpha: 0.1);
    Color backgroundColor = Colors.white.withValues(alpha: 0.08);

    if (showFeedback) {
      if (isSelected && isCorrect) {
        borderColor = const Color(0xFFEAB308).withValues(alpha: 0.5);
        backgroundColor = const Color(0xFFEAB308).withValues(alpha: 0.1);
      } else if (isSelected && !isCorrect) {
        borderColor = Colors.red.withValues(alpha: 0.5);
        backgroundColor = Colors.red.withValues(alpha: 0.1);
      } else if (isCorrect) {
        borderColor = const Color(0xFFEAB308).withValues(alpha: 0.5);
        backgroundColor = const Color(0xFFEAB308).withValues(alpha: 0.1);
      }
    } else if (isSelected) {
      borderColor = const Color(0xFFEAB308).withValues(alpha: 0.5);
      backgroundColor = const Color(0xFFEAB308).withValues(alpha: 0.1);
    }

    return GestureDetector(
      onTap: _hasCheckedAnswer
          ? null
          : () {
              setState(() {
                _selectedAnswerIndex = index;
              });
            },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(color: borderColor, width: 1.5),
            ),
            child: Row(
              children: [
                // Radio button
                Container(
                  width: 24.w,
                  height: 24.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected || (showFeedback && isCorrect)
                          ? const Color(0xFFEAB308)
                          : Colors.white.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: isSelected || (showFeedback && isCorrect)
                        ? Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEAB308),
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                  ),
                ),

                SizedBox(width: 12.w),

                // Option text
                Expanded(
                  child: Text(
                    widget.options[index],
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),

                // Checkmark for correct answer
                if (showFeedback && isCorrect)
                  Icon(
                    Icons.check_circle,
                    size: 24.sp,
                    color: const Color(0xFFEAB308),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckButton() {
    final bool canCheck = _selectedAnswerIndex != null && !_hasCheckedAnswer;

    return GestureDetector(
      onTap: canCheck ? _checkAnswer : null,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          gradient: canCheck
              ? const LinearGradient(
                  colors: [Color(0xFFEAB308), Color(0xFFCA8A04)],
                )
              : LinearGradient(
                  colors: [const Color(0xFF475569), const Color(0xFF334155)],
                ),
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: canCheck
              ? [
                  BoxShadow(
                    color: const Color(0xFFEAB308).withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'تحقق من الإجابة',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: canCheck ? const Color(0xFF061715) : Colors.white,
              ),
            ),
            SizedBox(width: 8.w),
            Icon(
              Icons.arrow_back,
              size: 20.sp,
              color: canCheck ? const Color(0xFF061715) : Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
