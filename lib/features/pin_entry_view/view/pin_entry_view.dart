import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/children/view_model/children_cubit.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

class _AnimatedAnimalCell extends StatefulWidget {
  final String emoji;
  final VoidCallback onTap;

  const _AnimatedAnimalCell({required this.emoji, required this.onTap});

  @override
  State<_AnimatedAnimalCell> createState() => _AnimatedAnimalCellState();
}

class _AnimatedAnimalCellState extends State<_AnimatedAnimalCell>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.9,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap();
  }

  void _handleTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.15),
                  width: 1.r,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 15.r,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(widget.emoji, style: TextStyle(fontSize: 48.sp)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ChildPinEntryScreen extends StatefulWidget {
  final String? childName;
  final String? childAvatar;
  final List<String>? animalCodes;

  const ChildPinEntryScreen({
    super.key,
    this.childName,
    this.childAvatar,
    this.animalCodes,
  });

  @override
  State<ChildPinEntryScreen> createState() => _ChildPinEntryScreenState();
}

class _ChildPinEntryScreenState extends State<ChildPinEntryScreen>
    with TickerProviderStateMixin {
  int currentPinLength = 0;
  List<String>? _cachedDisplayAnimals;
  bool _hasFetchedAnimals = false;
  DateTime? _lastTapTime;
  bool _isVerifying = false;
  bool _showError = false;
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  static const Map<String, String> animalEmojis = {
    'dog': '🐶',
    'cat': '🐱',
    'lion': '🦁',
    'fox': '🦊',
    'panda': '🐼',
    'rabbit': '🐰',
    'bear': '🐻',
    'tiger': '🐯',
    'wolf': '🐺',
    'zebra': '🦓',
    'horse': '🐴',
    'cow': '🐮',
    'pig': '🐷',
    'chicken': '🐔',
    'duck': '🦆',
    'frog': '🐸',
    'monkey': '🐵',
    'elephant': '🐘',
    'giraffe': '🦒',
    'penguin': '🐧',
    'koala': '🐨',
    'sloth': '🦥',
    'owl': '🦉',
    'parrot': '🦜',
    'unicorn': '🦄',
    'butterfly': '🦋',
    'ladybug': '🐞',
    'bee': '🐝',
  };

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(
      begin: 0,
      end: 24,
    ).chain(CurveTween(curve: Curves.elasticIn)).animate(_shakeController);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasFetchedAnimals) {
        _hasFetchedAnimals = true;
        context.read<ChildrenCubit>().fetchAvailableAnimals();
      }
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  List<String> _computeDisplayAnimals(ChildrenState? cubitState) {
    final codes = widget.animalCodes;

    List<String> fillRemainingSlots(List<String> existing) {
      final result = List<String>.from(existing);
      for (final emoji in animalEmojis.values) {
        if (result.length >= 9) break;
        if (!result.contains(emoji)) {
          result.add(emoji);
        }
      }
      return result;
    }

    if (codes != null && codes.isNotEmpty) {
      final emojis = <String>[];
      for (final code in codes) {
        final emoji = animalEmojis[code.toLowerCase()];
        if (emoji != null) {
          emojis.add(emoji);
        }
      }
      if (emojis.isNotEmpty) {
        return fillRemainingSlots(emojis);
      }
    }

    if (cubitState?.availableAnimals != null &&
        cubitState!.availableAnimals!.isNotEmpty) {
      final availableEmojis = <String>[];
      for (final animal in cubitState.availableAnimals!) {
        if (animal.icon != null) {
          availableEmojis.add(animal.icon!);
        }
      }
      if (availableEmojis.isNotEmpty) {
        return fillRemainingSlots(availableEmojis);
      }
    }

    return fillRemainingSlots(<String>[]);
  }

  void _onAnimalTap() {
    if (_isVerifying) return;

    final now = DateTime.now();
    if (_lastTapTime != null &&
        now.difference(_lastTapTime!).inMilliseconds < 300) {
      return;
    }
    _lastTapTime = now;

    if (currentPinLength >= 3) return;

    setState(() {
      currentPinLength++;
      _showError = false;
    });

    if (currentPinLength == 3) {
      _verifyPin();
    }
  }

  void _onBackspace() {
    if (_isVerifying) return;
    if (currentPinLength > 0) {
      setState(() {
        currentPinLength--;
        _showError = false;
      });
    }
  }

  void _verifyPin() {
    setState(() {
      _isVerifying = true;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;

      final isValid =
          widget.animalCodes != null && widget.animalCodes!.isNotEmpty;

      setState(() {
        _isVerifying = false;
        if (!isValid) {
          _showError = true;
          _shakeController.forward(from: 0);
        } else {
          currentPinLength = 0;
        }
      });

      if (isValid) {
        context.go('/home');
      }
    });
  }

  void _onRetry() {
    context.read<ChildrenCubit>().fetchAvailableAnimals();
  }

  Widget _buildShimmerGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1,
      ),
      itemCount: 9,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
              width: 1.r,
            ),
          ),
          child: Center(
            child: Container(
              width: 48.r,
              height: 48.r,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorWidget(AppLocalizations? loc) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error_outline, color: Colors.red[300], size: 48.r),
        SizedBox(height: 16.h),
        Text(
          loc?.errorLoadingStories ?? 'حدث خطأ في تحميل الحيوانات',
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: Colors.red,
          ),
        ),
        SizedBox(height: 16.h),
        ElevatedButton(
          onPressed: _onRetry,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red[700],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Text(
            loc?.retry ?? 'إعادة المحاولة',
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnimalGrid(
    List<String> displayAnimals,
    ChildrenState cubitState,
    AppLocalizations? loc,
  ) {
    final hasData = displayAnimals.isNotEmpty;

    if (cubitState.status == ChildrenStatus.loading && !hasData) {
      return _buildShimmerGrid();
    }

    if (cubitState.status == ChildrenStatus.error &&
        cubitState.errorMessage != null &&
        !hasData) {
      return _buildErrorWidget(loc);
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1,
      ),
      itemCount: displayAnimals.length,
      itemBuilder: (context, index) {
        return _AnimatedAnimalCell(
          emoji: displayAnimals[index],
          onTap: _onAnimalTap,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return BlocBuilder<ChildrenCubit, ChildrenState>(
      builder: (context, cubitState) {
        final needsRecompute =
            cubitState.status == ChildrenStatus.loaded ||
            cubitState.status == ChildrenStatus.initial;

        if (needsRecompute &&
            (_cachedDisplayAnimals == null || widget.animalCodes != null)) {
          _cachedDisplayAnimals = _computeDisplayAnimals(cubitState);
        }

        final displayAnimals =
            _cachedDisplayAnimals ?? _computeDisplayAnimals(cubitState);

        return Scaffold(
          body: ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return AnimatedBuilder(
                animation: _shakeAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(
                      _shakeAnimation.value *
                          ((_shakeAnimation.value > 0) ? 1 : -1),
                      0,
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topRight,
                          radius: 1.2,
                          colors: [
                            Color(0xFF1A2C55),
                            Color(0xFF051635),
                            Color(0xFF020A1C),
                          ],
                          stops: [0.0, 0.6, 1.0],
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: -80.h,
                            left: -80.h,
                            child: Container(
                              width: 400.w,
                              height: 400.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.purple.withValues(alpha: 0.12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.purple.withValues(alpha: 0.4),
                                    blurRadius: 120.r,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -80.h,
                            right: -80.h,
                            child: Container(
                              width: 400.w,
                              height: 400.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue.withValues(alpha: 0.12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.withValues(alpha: 0.4),
                                    blurRadius: 120.r,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0.4.sh,
                            right: 0.1.sw,
                            child: Container(
                              width: 200.w,
                              height: 200.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(
                                  0xFFFFC107,
                                ).withValues(alpha: 0.07),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFFFC107,
                                    ).withValues(alpha: 0.3),
                                    blurRadius: 100.r,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SafeArea(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: IconButton(
                                      icon: Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 32.sp,
                                        color: Colors.white70,
                                      ),
                                      onPressed: () {
                                        context.pop();
                                      },
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Center(
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxWidth: 360.w,
                                      ),
                                      child: _buildGlassPanel(
                                        displayAnimals,
                                        cubitState,
                                        loc,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(bottom: 24.h),
                                  child: Text(
                                    loc?.appTitle != null
                                        ? '${loc!.appTitle} | ${loc.stories}'
                                        : 'Layan+ | قصص تفاعلية',
                                    style: MainTextStyle.mediumTextStyle(
                                      fontSize: 12,
                                      color: Colors.blue[200]!.withValues(
                                        alpha: 0.8,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildGlassPanel(
    List<String> displayAnimals,
    ChildrenState cubitState,
    AppLocalizations? loc,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(28.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1.r,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 32.r,
                spreadRadius: 0,
              ),
            ],
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 110.r,
                      height: 110.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFFFFC107,
                            ).withValues(alpha: 0.4),
                            blurRadius: 40.r,
                            spreadRadius: 10.r,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 96.r,
                      height: 96.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                          width: 4.r,
                        ),
                      ),
                      child: ClipOval(
                        child: SafeNetworkImage(
                          url: widget.childAvatar,
                          fit: BoxFit.cover,
                          customPlaceholder: Container(
                            color: Colors.blue[900],
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 48,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Text(
                  widget.childName != null
                      ? loc?.helloUser(widget.childName!) ??
                            'أهلاً ${widget.childName}!'
                      : loc?.helloWorld ?? 'أهلاً!',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 26,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  loc?.pinEntry ?? 'أدخل رمز الحيوانات السري خاص بك',
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: Colors.grey[300]!,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),
                _buildPinDots(),
                SizedBox(height: 40.h),
                if (_isVerifying)
                  _buildLoadingIndicator(loc)
                else
                  _buildAnimalGrid(displayAnimals, cubitState, loc),
                if (_showError)
                  Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: Text(
                      'الرمز غير صحيح',
                      style: MainTextStyle.regularTextStyle(
                        fontSize: 14,
                        color: Colors.red[300] ?? Colors.red,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPinDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        bool isFilled = index < currentPinLength;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: GestureDetector(
            onLongPress: _onBackspace,
            child: Container(
              width: 56.w,
              height: 64.h,
              decoration: BoxDecoration(
                border: Border.all(
                  color: _showError
                      ? Colors.red[400]!
                      : isFilled
                      ? const Color(0xFFFFC107)
                      : Colors.white.withValues(alpha: 0.2),
                  width: 2.r,
                ),
                borderRadius: BorderRadius.circular(20.r),
                color: isFilled
                    ? Colors.black.withValues(alpha: 0.4)
                    : Colors.black.withValues(alpha: 0.2),
              ),
              child: Center(
                child: AnimatedOpacity(
                  opacity: isFilled ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    width: 16.r,
                    height: 16.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFC107),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.6),
                          blurRadius: 10.r,
                          spreadRadius: 2.r,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildLoadingIndicator(AppLocalizations? loc) {
    return Column(
      children: [
        SizedBox(
          width: 40.r,
          height: 40.r,
          child: CircularProgressIndicator(
            strokeWidth: 3.r,
            valueColor: AlwaysStoppedAnimation<Color>(
              const Color(0xFFFFC107).withValues(alpha: 0.8),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          loc?.loading ?? 'جاري التحقق...',
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: Colors.grey[300] ?? Colors.grey,
          ),
        ),
        SizedBox(height: 100.h),
      ],
    );
  }
}
