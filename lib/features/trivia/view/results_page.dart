import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/trivia/view/widgets/result_background.dart';
import 'package:layan_plus/features/trivia/view_model/trivia_cubit.dart';

class ResultsPage extends StatelessWidget {
  final int totalPoints;

  const ResultsPage({
    super.key,
    required this.totalPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            const ResultsBackground(),
            _buildStars(),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: IntrinsicHeight(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildHeader(),
                              SizedBox(height: 24.h),
                              _buildScoreCard(),
                              SizedBox(height: 24.h),
                              _buildActionButtons(context),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStars() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: 0.25.sh,
              left: 40.w,
              child: _buildStar(size: 4.w, color: const Color(0xFFFFC107)),
            ),
            Positioned(
              top: 40.h,
              right: 0.25.sw,
              child: _buildStar(size: 2.w, color: const Color(0xFFFFC107)),
            ),
            Positioned(
              bottom: 0.33.sh,
              left: 0.33.sw,
              child: _buildFloatingStar(size: 3.w, color: const Color(0xFFFEF08A)),
            ),
            Positioned(
              top: 0.33.sh,
              right: 40.w,
              child: _buildStar(size: 3.w, color: const Color(0xFF06B6D4)),
            ),
            Positioned(
              bottom: 0.25.sh,
              left: 0.25.sw,
              child: _buildStar(size: 2.w, color: const Color(0xFF3B82F6)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStar({
    required double size,
    required Color color,
  }) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(seconds: 3),
      tween: Tween(begin: 0.8, end: 1.2),
      curve: Curves.easeInOut,
      builder: (_, value, __) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: 0.6,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.5),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFloatingStar({
    required double size,
    required Color color,
  }) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(seconds: 4),
      tween: Tween(begin: -6.0, end: 6.0),
      curve: Curves.easeInOut,
      builder: (_, value, __) {
        return Transform.translate(
          offset: Offset(0, value),
          child: Opacity(
            opacity: 0.5,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 130.w,
          height: 130.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFEAB308).withValues(alpha: 0.2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFEAB308).withValues(alpha: 0.3),
                blurRadius: 60,
              ),
            ],
          ),
          child: Icon(
            Icons.emoji_events_rounded,
            size: 64.sp,
            color: const Color(0xFFFFC107),
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          'انتهى التحدي!',
          style: TextStyle(
            fontSize: 32.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'أداء رائع يا أبطال',
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFFBFDBFE),
          ),
        ),
      ],
    );
  }

  Widget _buildScoreCard() {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(maxWidth: 420.w),
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 24.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.r),
        color: Colors.black.withValues(alpha: 0.25),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Text(
            'مجموع النقاط',
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[300]),
          ),
          SizedBox(height: 12.h),
          Text(
            '$totalPoints',
            style: TextStyle(
              fontSize: 72.sp,
              fontWeight: FontWeight.w900,
              color: const Color(0xFFFFC107),
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFC107).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              'ممتاز!',
              style: TextStyle(
                color: const Color(0xFFFFC107),
                fontWeight: FontWeight.bold,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        TriviaGlassButton(
          isPrimary: true,
          onTap: () {
            context.read<TriviaCubit>().resetQuiz();
            Navigator.pop(context);
          },
          child: _buttonContent(Icons.replay_rounded, 'لعب مرة أخرى', dark: true),
        ),
        SizedBox(height: 16.h),
        TriviaGlassButton(
          onTap: () {
            context.read<TriviaCubit>().resetQuiz();
            Navigator.pop(context);
          },
          child: _buttonContent(Icons.home_rounded, 'القائمة الرئيسية'),
        ),
      ],
    );
  }

  Widget _buttonContent(IconData icon, String text, {bool dark = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 22.sp, color: dark ? const Color(0xFF0F172A) : Colors.white),
        SizedBox(width: 8.w),
        Text(
          text,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: dark ? const Color(0xFF0F172A) : Colors.white,
          ),
        ),
      ],
    );
  }
}
class TriviaGlassButton extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  final bool isPrimary;

  const TriviaGlassButton({
    super.key,
    required this.onTap,
    required this.child,
    this.isPrimary = false,
  });

  @override
  State<TriviaGlassButton> createState() => _TriviaGlassButtonState();
}

class _TriviaGlassButtonState extends State<TriviaGlassButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: widget.isPrimary
                ? [
              BoxShadow(
                color: const Color(0xFFFFC107).withValues(alpha: 0.45),
                blurRadius: 24,
                offset: const Offset(0, 6),
              ),
            ]
                : [],
          ),
          child: widget.isPrimary
              ? _buildPrimaryButton()
              : _buildSecondaryButton(),
        ),
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFC107),
            Color(0xFFFACC15),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: widget.child,
    );
  }

  Widget _buildSecondaryButton() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
