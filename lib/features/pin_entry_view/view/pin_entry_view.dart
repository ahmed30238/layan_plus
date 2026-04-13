import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/children/view_model/children_cubit.dart';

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

class _ChildPinEntryScreenState extends State<ChildPinEntryScreen> {
  int currentPinLength = 0;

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

  late List<String> displayAnimals;

  @override
  void initState() {
    super.initState();
    displayAnimals = _getDisplayAnimals(null);
  }

  List<String> _getDisplayAnimals(ChildrenState? cubitState) {
    final codes = widget.animalCodes;

    if (codes != null && codes.isNotEmpty) {
      final emojis = <String>[];
      for (final code in codes) {
        final emoji = animalEmojis[code.toLowerCase()];
        if (emoji != null) {
          emojis.add(emoji);
        }
      }
      if (emojis.isNotEmpty) {
        while (emojis.length < 9) {
          final randomAnimal = animalEmojis.entries.toList()..shuffle();
          for (final entry in randomAnimal) {
            if (!emojis.contains(entry.value)) {
              emojis.add(entry.value);
              if (emojis.length >= 9) break;
            }
          }
        }
        return emojis.take(9).toList();
      }
    }

    if (cubitState?.availableAnimals != null && cubitState!.availableAnimals!.isNotEmpty) {
      final animalMap = <String, String>{};
      for (final animal in cubitState.availableAnimals!) {
        if (animal.code != null && animal.icon != null) {
          animalMap[animal.code!.toLowerCase()] = animal.icon!;
        }
      }
      final availableEmojis = <String>[];
      for (final code in animalMap.keys) {
        final emoji = animalMap[code];
        if (emoji != null) {
          availableEmojis.add(emoji);
        }
      }
      if (availableEmojis.length >= 9) {
        availableEmojis.shuffle();
        return availableEmojis.take(9).toList();
      }
    }

    final allEmojis = animalEmojis.values.toList()..shuffle();
    return allEmojis.take(9).toList();
  }

  void _onAnimalTap() {
    if (currentPinLength >= 3) return;

    setState(() {
      currentPinLength++;
    });

    if (currentPinLength == 3) {
      Future.delayed(const Duration(milliseconds: 600), () {
        setState(() {
          currentPinLength = 0;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChildrenCubit, ChildrenState>(
      builder: (context, cubitState) {
        displayAnimals = _getDisplayAnimals(cubitState);

        return Scaffold(
          body: ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return Container(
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
                          color: const Color(0xFFFFC107).withValues(alpha: 0.07),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFC107).withValues(alpha: 0.3),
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
                                constraints: BoxConstraints(maxWidth: 360.w),
                                child: _buildGlassPanel(),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 24.h),
                            child: Text(
                              'Layan+ | قصص تفاعلية',
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: Colors.blue[200]!.withValues(alpha: 0.8),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildGlassPanel() {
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
                            color: const Color(0xFFFFC107).withValues(alpha: 0.4),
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
                        child: widget.childAvatar != null
                            ? Image.network(
                                widget.childAvatar!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, __) =>
                                    Container(color: Colors.blue[900]),
                              )
                            : Container(
                                color: Colors.blue[900],
                                child: const Icon(
                                  Icons.person,
                                  color: Colors.white,
                                  size: 48,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Text(
                  widget.childName != null
                      ? 'أهلاً ${widget.childName}!'
                      : 'أهلاً!',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 26,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'أدخل رمز الحيوانات السري الخاص بك',
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14,
                    color: Colors.grey[300]!,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    bool isFilled = index < currentPinLength;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Container(
                        width: 56.w,
                        height: 64.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: isFilled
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
                                    color: const Color(0xFFFFC107)
                                        .withValues(alpha: 0.6),
                                    blurRadius: 10.r,
                                    spreadRadius: 2.r,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 40.h),
                GridView.builder(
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
                    return GestureDetector(
                      onTap: _onAnimalTap,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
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
                          child: Text(
                            displayAnimals[index],
                            style: TextStyle(fontSize: 48.sp),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 32.h),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'نسيت الرمز؟',
                    style: MainTextStyle.regularTextStyle(
                      fontSize: 14,
                      color: const Color(0xFFFFC107),
                      decoration: TextDecoration.underline,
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
}