import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/component/back_button.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:go_router/go_router.dart';

class StoryDetailsScreen extends StatelessWidget {
  const StoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              // Main Content
              SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 70.h), // Space for fixed header
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          HeroSection(),
                          SizedBox(height: 32.h),
                          _buildChaptersList(),
                        ],
                      ),
                    ),
                    SizedBox(height: 96.h), // Space for bottom nav
                  ],
                ),
              ),

              // Fixed Header (Glassmorphism)
              _buildGlassHeader(context),

              // Fixed Bottom Navigation (Glassmorphism)
              // Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomNav()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassHeader(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: 56.h,
            decoration: BoxDecoration(
              color: const Color(0xFF050B20).withValues(alpha: 0.8),
              border: const Border(
                bottom: BorderSide(
                  color: Color.fromRGBO(255, 255, 255, 0.1),
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back button
                    CustomBackButton(),
                    SizedBox(width: 32.w), // Spacer for symmetry
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChaptersList() {
    return Column(
      children: [
        // Chapter 1 - Completed
        ChapterItem(
          title: 'عام الفيل',
          description: 'جيش أبرهة يقترب من مكة لهدم الكعبة.',
          chapterNumber: '١',
          status: ChapterStatus.completed,
        ),
        SizedBox(height: 16.h),

        // Chapter 2 - Completed
        ChapterItem(
          title: 'مولد القائد',
          description: 'أحداث معجزة تحيط بمولد النبي محمد ﷺ.',
          chapterNumber: '٢',
          status: ChapterStatus.completed,
        ),
        SizedBox(height: 16.h),

        // Chapter 3 - Current
        ChapterItem(
          title: 'غار حراء',
          description: 'العزلة والتفكر ونزول الوحي جبريل عليه السلام.',
          chapterNumber: '٣',
          status: ChapterStatus.current,
        ),
        SizedBox(height: 16.h),

        // Chapter 4 - Locked
        ChapterItem(
          title: 'الدعوة الجهرية',
          description: 'بداية الدعوة للإسلام على جبل الصفا وسط المعارضة.',
          chapterNumber: '٤',
          status: ChapterStatus.locked,
        ),
      ],
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const GlassCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: const Color(0xFF131a33).withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: const Color.fromRGBO(255, 255, 255, 0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

// Chapter Item Widget
enum ChapterStatus { completed, current, locked }

class ChapterItem extends StatelessWidget {
  final String title;
  final String description;
  final String chapterNumber;
  final ChapterStatus status;

  const ChapterItem({
    super.key,
    required this.title,
    required this.description,
    required this.chapterNumber,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: status != ChapterStatus.locked ? () {} : null,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: status == ChapterStatus.current
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.transparent,
              border: status == ChapterStatus.current
                  ? Border.all(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.5),
                      width: 1,
                    )
                  : null,
            ),
            child: Stack(
              children: [
                // Current chapter glow effect
                if (status == ChapterStatus.current)
                  Positioned(
                    right: -16.w,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      width: 4.w,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(2.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFFC107),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),

                Row(
                  children: [
                    // Status Icon
                    Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: status == ChapterStatus.current
                            ? const Color(0xFFFFC107)
                            : status == ChapterStatus.completed
                            ? const Color(0xFFFFC107).withValues(alpha: 0.1)
                            : Colors.white.withValues(alpha: 0.05),
                        border: status == ChapterStatus.completed
                            ? Border.all(
                                color: const Color(
                                  0xFFFFC107,
                                ).withValues(alpha: 0.3),
                                width: 2,
                              )
                            : status == ChapterStatus.locked
                            ? Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                                width: 2,
                              )
                            : null,
                        boxShadow: status == ChapterStatus.current
                            ? [
                                BoxShadow(
                                  color: const Color(
                                    0xFFFFC107,
                                  ).withValues(alpha: 0.3),
                                  blurRadius: 20,
                                ),
                              ]
                            : null,
                      ),
                      child: Icon(
                        status == ChapterStatus.locked
                            ? Icons.lock
                            : status == ChapterStatus.current
                            ? Icons.play_arrow_rounded
                            : Icons.check,
                        color: status == ChapterStatus.current
                            ? const Color(0xFF050B20)
                            : status == ChapterStatus.completed
                            ? const Color(0xFFFFC107)
                            : Colors.white.withValues(alpha: 0.5),
                        size: 24.sp,
                      ),
                    ),

                    SizedBox(width: 16.w),

                    // Chapter Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Text(
                                'الفصل $chapterNumber',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: status == ChapterStatus.locked
                                      ? const Color(
                                          0xFFFFC107,
                                        ).withValues(alpha: 0.7)
                                      : const Color(0xFFFFC107),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: status == ChapterStatus.current
                                  ? const Color(0xFFd1d5db)
                                  : const Color(0xFF9ca3af),
                            ),
                          ),
                        ],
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
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image with badges
        Stack(
          children: [
            // Main Image
            Container(
              width: double.infinity,
              height: 375.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(
                  color: const Color.fromRGBO(255, 255, 255, 0.1),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24.r),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuDaeAUIrJM9RXUQjgbb15snOaKDTI7N6QP15P0WTjnQW2U_L-pKhpd9cxPWhYyBi9t3pRjk7jwdI0vvfe_9ycvMwUTaPBiqUZjk-pDbKsEQbR_Sgbet3yJIuPpk1ep5YHfRul19yF41mNs0zg8pULIentmwkMYPhCsUw35n7-ilaZtuRdf0tn7Qy1VWX5Xap17OVv1J5sg0lmR_IejZxtytiz8Iq89ge10LwOj21kZLcgF02UyKHdnCSftpfFR2AfV8PezXyS7n0zc',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: const Color(0xFF131a33),
                          child: Icon(
                            Icons.image,
                            size: 64.sp,
                            color: Colors.white30,
                          ),
                        );
                      },
                    ),
                    // Gradient overlay
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            const Color(0xFF050B20).withValues(alpha: 0.6),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Rating Badge (top right)
            Positioned(
              top: 16.h,
              right: 16.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131a33).withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: const Color.fromRGBO(255, 255, 255, 0.1),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star,
                          color: const Color(0xFFFFC107),
                          size: 14.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '٤.٩',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Category Badge (top left)
            Positioned(
              top: 16.h,
              left: 16.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131a33).withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: const Color.fromRGBO(255, 255, 255, 0.1),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'تاريخي',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Title Section
        Column(
          children: [
            Text(
              'العصر الذهبي',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 40.sp,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1.2,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
            SizedBox(height: 4.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'سيرة النبي محمد',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFFFC107),
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFFC107),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    'ﷺ',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFFFFC107),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Description
        Text(
          'انغمس في اللحظات الحاسمة التي شكلت التاريخ. من أسواق مكة المزدحمة إلى هدوء غار حراء، اختبر السيرة كما لم تفعل من قبل.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xFFd1d5db),
            height: 1.6,
          ),
        ),

        SizedBox(height: 24.h),

        // Progress Card (Glassmorphism)
        GlassCard(
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '٢٥٪',
                      style: TextStyle(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'التقدم الحالي',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: const Color(0xFF9ca3af),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'الفصل ٣ من ١٢',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Progress Bar
                Container(
                  width: double.infinity,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerRight,
                    widthFactor: 0.25,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFFFFC107,
                            ).withValues(alpha: 0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 16.h),

        // Continue Button
        Material(
          color: const Color(0xFFFFC107),
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            onTap: () {
              context.push(RoutePaths.preReadingStory);
            },
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'متابعة: الفصل ٣',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF050B20),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Transform.rotate(
                    angle: 3.14159, // 180 degrees
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: const Color(0xFF050B20),
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
