import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import '../view_model/wheel_of_luck_cubit.dart';
import '../view_model/wheel_of_luck_state.dart';

class WheelOfLuckPage extends StatefulWidget {
  const WheelOfLuckPage({super.key});

  @override
  State<WheelOfLuckPage> createState() => _WheelOfLuckPageState();
}

class _WheelOfLuckPageState extends State<WheelOfLuckPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic),
    );

    // تهيئة اللعبة
            context.read<WheelOfLuckCubit>().initializeGame(
              playerNames: [
                AppLocalizations.of(context)!.user,
                AppLocalizations.of(context)!.user,
                AppLocalizations.of(context)!.user,
              ],
      playerImages: [
        'https://picsum.photos/80/80?random=1',
        'https://picsum.photos/80/80?random=2',
        'https://picsum.photos/80/80?random=3',
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _spinWheel() {
    final cubit = context.read<WheelOfLuckCubit>();
    cubit.spinWheel();

    _controller.reset();
    _controller.forward().then((_) {
      cubit.stopWheel();
    });
  }

  void _showQuestionDialog(WheelOfLuckCubit cubit, QuestionShowing state) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return BlocProvider.value(
          value: cubit,
          child: Dialog(
            backgroundColor: Colors.transparent,
            child: _buildQuestionCard(state),
          ),
        );
      },
    );
  }

  Widget _buildQuestionCard(QuestionShowing state) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFF1A2C5B).withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 40,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context)!.yourQuestion,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                state.currentQuestion.text,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32.h),
              Text(
                AppLocalizations.of(context)!.whoAnswered,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: state.players
                    .map(
                      (player) => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: _buildPlayerOption(player),
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: 32.h),
              BlocBuilder<WheelOfLuckCubit, WheelOfLuckState>(
                builder: (context, state) {
                  if (state is QuestionAnswered) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                        context.read<WheelOfLuckCubit>().nextQuestion();
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2D4373),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.nextQuestion,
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
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerOption(Player player) {
    return BlocBuilder<WheelOfLuckCubit, WheelOfLuckState>(
      builder: (context, state) {
        final isAnswered = state is QuestionAnswered;
        final isSelected = isAnswered && state.answeringPlayer.id == player.id;

        return GestureDetector(
          onTap: isAnswered
              ? null
              : () {
                  context.read<WheelOfLuckCubit>().selectAnsweringPlayer(
                    player.id,
                  );
                },
          child: Column(
            children: [
              Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Colors.green
                        : Colors.white.withValues(alpha: 0.2),
                    width: isSelected ? 3 : 2,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.green.withValues(alpha: 0.5),
                            blurRadius: 10,
                          ),
                        ]
                      : null,
                ),
                child: ClipOval(
                  child: Image.network(
                    player.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade800,
                        child: Icon(
                          Icons.person,
                          size: 30.sp,
                          color: Colors.grey.shade600,
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                player.name,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isSelected
                      ? Colors.green
                      : Colors.white.withValues(alpha: 0.8),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
              if (isSelected)
                Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Text(
                    '+${(state).answeredQuestion.points}',
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<WheelOfLuckCubit>();
    return BlocListener<WheelOfLuckCubit, WheelOfLuckState>(
      listener: (context, state) {
        if (state is QuestionShowing) {
          _showQuestionDialog(cubit, state);
        } else if (state is GameCompleted) {
          _showGameCompletedDialog(state);
        }
      },
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: Center(
            child: Container(
              width: 375.w,
              height: 812.h,
              decoration: BoxDecoration(
                color: const Color(0xFF0B1D45),
                borderRadius: BorderRadius.circular(48.r),
                border: Border.all(color: const Color(0xFF1A2C5B), width: 8.w),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 40,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40.r),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        _buildStatusBar(),
                        _buildHeader(),
                        Expanded(child: _buildMainContent()),
                      ],
                    ),
                    _buildHomeIndicator(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showGameCompletedDialog(GameCompleted state) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2C5B).withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.emoji_events,
                      size: 64.sp,
                      color: const Color(0xFFFFC107),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      AppLocalizations.of(context)!.gameOver,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      AppLocalizations.of(context)!.winner(state.winner.name),
                      style: TextStyle(
                        fontSize: 20.sp,
                        color: const Color(0xFFFFC107),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    ...state.players.map(
                      (player) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              player.name,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.pointsKey(player.score),
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: const Color(0xFFFFC107),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(dialogContext).pop();
                              context.read<WheelOfLuckCubit>().restartGame();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFC107),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Center(
                                  child: Text(
                                    AppLocalizations.of(context)!.playAgain,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(dialogContext).pop();
                              context.read<WheelOfLuckCubit>().exitGame();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2D4373),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.1),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  AppLocalizations.of(context)!.exit,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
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
        );
      },
    );
  }

  Widget _buildStatusBar() {
    return Container(
      height: 32.h,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '9:41',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          Row(
            children: [
              _buildStatusIndicator(0.2),
              SizedBox(width: 6.w),
              _buildStatusIndicator(0.2),
              SizedBox(width: 6.w),
              _buildStatusIndicator(0.8),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator(double opacity) {
    return Container(
      width: 16.w,
      height: 16.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }

  Widget _buildHeader() {
    return BlocBuilder<WheelOfLuckCubit, WheelOfLuckState>(
      builder: (context, state) {
        String currentPlayerName = AppLocalizations.of(context)!.user;
        int currentPlayerScore = 1250;

        if (state is WheelOfLuckLoaded ||
            state is WheelSpinning ||
            state is WheelStopped ||
            state is QuestionShowing ||
            state is QuestionAnswered) {
          final players = (state as dynamic).players as List<Player>;
          final currentPlayerIndex =
              (state as dynamic).currentPlayerIndex as int;
          final currentPlayer = players[currentPlayerIndex];
          currentPlayerName = currentPlayer.name;
          currentPlayerScore = 1250 + currentPlayer.score;
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildGlassButton(Icons.menu),
                  Text(
                    'Layan+',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFFFC107),
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://picsum.photos/80/80?random=user',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              _buildUserInfoCard(currentPlayerName, currentPlayerScore),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGlassButton(IconData icon) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Icon(icon, size: 20.sp, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildUserInfoCard(String playerName, int score) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: const Color(0xFF0B1D45).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.37),
                blurRadius: 32,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.user,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '$playerName (${AppLocalizations.of(context)!.explorer})',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                  border: Border.all(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.monetization_on,
                      size: 14.sp,
                      color: const Color(0xFFFFC107),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      '$score',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return BlocBuilder<WheelOfLuckCubit, WheelOfLuckState>(
      builder: (context, state) {
        if (state is WheelOfLuckInitial) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFC107)),
          );
        }

        return Stack(
          children: [
            // Background gradients
            Positioned(
              top: 80.h,
              right: -50.w,
              child: Container(
                width: 256.w,
                height: 256.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.blue.shade600.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 160.h,
              left: -50.w,
              child: Container(
                width: 256.w,
                height: 256.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.purple.shade600.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Main content
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    SizedBox(height: 16.h),
                    _buildTopBar(state),
                    SizedBox(height: 32.h),
                    _buildPlayerAvatars(state),
                    SizedBox(height: 40.h),
                    _buildWheel(state),
                    SizedBox(height: 48.h),
                    _buildSpinButton(state),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTopBar(WheelOfLuckState state) {
    int currentRound = 1;
    int totalRounds = 4;

    if (state is WheelOfLuckLoaded ||
        state is WheelSpinning ||
        state is WheelStopped ||
        state is QuestionShowing ||
        state is QuestionAnswered) {
      currentRound = (state as dynamic).currentRound;
      totalRounds = (state as dynamic).totalRounds;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            children: [
              Text(
                AppLocalizations.of(context)!.round,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                '|',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                '$currentRound / $totalRounds',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            context.read<WheelOfLuckCubit>().exitGame();
          },
          child: Row(
            children: [
              Transform.rotate(
                angle: math.pi,
                child: Icon(
                  Icons.arrow_back,
                  size: 18.sp,
                  color: Colors.grey.shade400,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                AppLocalizations.of(context)!.exit,
                style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade400),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerAvatars(WheelOfLuckState state) {
    List<Player> players = [];

    if (state is WheelOfLuckLoaded ||
        state is WheelSpinning ||
        state is WheelStopped ||
        state is QuestionShowing ||
        state is QuestionAnswered) {
      players = (state as dynamic).players;
    }

    if (players.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildPlayerAvatar(players[0]),
        SizedBox(width: 24.w),
        Transform.translate(
          offset: Offset(0, -5.h),
          child: Transform.scale(
            scale: 1.1,
            child: _buildPlayerAvatar(players[1]),
          ),
        ),
        SizedBox(width: 24.w),
        _buildPlayerAvatar(players[2]),
      ],
    );
  }

  Widget _buildPlayerAvatar(Player player) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: player.isActive ? 64.w : 56.w,
              height: player.isActive ? 64.w : 56.w,
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: player.isActive
                      ? Colors.purple.shade500
                      : Colors.transparent,
                  width: 2,
                ),
                boxShadow: player.isActive
                    ? [
                        BoxShadow(
                          color: Colors.purple.shade500.withValues(alpha: 0.4),
                          blurRadius: 15,
                        ),
                      ]
                    : null,
              ),
              child: ClipOval(
                child: Image.network(player.imageUrl, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              top: -8.h,
              right: -8.w,
              child: Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFC107),
                  border: Border.all(color: const Color(0xFF0B1D45), width: 2),
                ),
                child: Center(
                  child: Text(
                    '${player.score}',
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          player.name,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: player.isActive ? FontWeight.bold : FontWeight.w500,
            color: player.isActive
                ? Colors.purple.shade400
                : Colors.white.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildWheel(WheelOfLuckState state) {
    double wheelRotation = 0.0;

    if (state is WheelSpinning) {
      wheelRotation = state.targetRotation;
    } else if (state is WheelStopped ||
        state is QuestionShowing ||
        state is QuestionAnswered) {
      wheelRotation = (state as dynamic).wheelRotation;
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        // Glow effect
        Container(
          width: 256.w,
          height: 256.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.05),
                blurRadius: 80,
                spreadRadius: 20,
              ),
            ],
          ),
        ),

        // Spinning wheel
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _animation.value * wheelRotation,
              child: child,
            );
          },
          child: Container(
            width: 256.w,
            height: 256.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade800, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 40,
                ),
              ],
            ),
            child: CustomPaint(painter: WheelPainter()),
          ),
        ),

        // Center dot
        Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 4,
              ),
            ],
          ),
        ),

        // Pointer at top
        Positioned(
          top: -16.h,
          child: CustomPaint(size: Size(32.w, 32.w), painter: PointerPainter()),
        ),
      ],
    );
  }

  Widget _buildSpinButton(WheelOfLuckState state) {
    final isSpinning = state is WheelSpinning;
    final canSpin = state is WheelOfLuckLoaded;

    return GestureDetector(
      onTap: canSpin ? _spinWheel : null,
      child: Opacity(
        opacity: canSpin ? 1.0 : 0.5,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFC107),
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFC107).withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: isSpinning ? _controller.value * math.pi * 2 : 0,
                    child: child,
                  );
                },
                child: Icon(Icons.sync, size: 24.sp, color: Colors.black),
              ),
              SizedBox(width: 8.w),
              Text(
                isSpinning
                    ? AppLocalizations.of(context)!.spinning
                    : AppLocalizations.of(context)!.spinWheel,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Positioned(
      bottom: 8.h,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          width: 128.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade600,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
      ),
    );
  }
}

class WheelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final colors = [
      const Color(0xFFA855F7), // Purple
      const Color(0xFFFBBF24), // Yellow
      const Color(0xFF10B981), // Green
      const Color(0xFF3B82F6), // Blue
    ];

    for (int i = 0; i < 4; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        (i * math.pi / 2),
        math.pi / 2,
        true,
        paint,
      );
    }

    // Draw lines
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      linePaint,
    );

    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PointerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFF0F4F8)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width / 2, size.height);
    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);

    // Shadow
    canvas.drawShadow(path, Colors.black, 4, true);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
