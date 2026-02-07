import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';

class PreReadingStory extends StatelessWidget {
  const PreReadingStory({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF00103A), // background-dark
        body: Stack(
          children: [
            // Background blur blobs
            Positioned(
              top: -60.h,
              left: -60.w,
              child: Container(
                width: 300.w,
                height: 300.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2472).withValues(alpha: 0.20),
                  shape: BoxShape.circle,
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 120, sigmaY: 120),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
            Positioned(
              top: 250.h,
              right: 0,
              child: Container(
                width: 250.w,
                height: 250.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A237E).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
            // Main content
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 24.h,
                  bottom: 100.h,
                ),
                child: Column(
                  children: [
                    _buildHeader(context),
                    // SizedBox(height: 8.h),
                    // _buildStoryImage(),
                    SizedBox(height: 8.h),
                    _buildMetaPills(),
                    SizedBox(height: 24.h),
                    _buildTitleSection(),
                    SizedBox(height: 24.h),
                    ActionBtns(),
                    SizedBox(height: 24.h),
                    _buildLearningGoals(),
                    SizedBox(height: 16.h),
                    _buildRewardsCard(),
                  ],
                ),
              ),
            ),
            // Bottom Navigation
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildGlassPillButton(Icons.arrow_back, () {
            context.pop();
          }),
          Row(
            children: [
              _buildGlassPillButton(Icons.bookmark_border, () {}),
              SizedBox(width: 8.w),
              _buildGlassPillButton(Icons.share, () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGlassPillButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: const Color(0xFFFFFFFF).withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(icon, color: Colors.white, size: 24.sp),
            ),
          ),
        ),
      ),
    );
  }

  // Widget _buildStoryImage() {
  //   return Container(
  //     width: double.infinity,
  //     // aspectRatio: 1,
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(32.r),
  //       border: Border.all(
  //         color: const Color(0xFFFFD700).withValues(alpha: 0.4),
  //         width: 1,
  //       ),
  //       boxShadow: [
  //         BoxShadow(
  //           color: const Color(0xFFFFD700).withValues(alpha: 0.3),
  //           blurRadius: 15,
  //           spreadRadius: 0,
  //         ),
  //       ],
  //     ),
  //     child: ClipRRect(
  //       borderRadius: BorderRadius.circular(32.r),
  //       child: Stack(
  //         children: [
  //           // Image
  //           Positioned.fill(
  //             child: Image.network(
  //               'https://lh3.googleusercontent.com/aida-public/AB6AXuAkbTTaAfyoEBbaV8Vr1NHV-bV4Ss2O9G8m_K5QmfLv3Lk-YKjylaImXKqieU9cYpG0MTwcwhpoTBjK3FvuiIP8C3d65d7pGuyq_YJraGOLrgQIGQD-mk852rUVBfbpdfcD9RvMHS4BMmVeljGewG3699ADrtTqvyJfYZZhWeMUAHQikzgVRoKhljIn9EL2P-HLiAvSQRkx3H5fIAETYUvzZyWLsUrETm9368jQPD7GrePxpHi9nMSheuafmNuy9q347d3n2IOdWsE',
  //               fit: BoxFit.cover,
  //             ),
  //           ),
  //           // Gradient overlay
  //           Positioned.fill(
  //             child: Container(
  //               decoration: BoxDecoration(
  //                 gradient: LinearGradient(
  //                   begin: Alignment.topCenter,
  //                   end: Alignment.bottomCenter,
  //                   colors: [
  //                     Colors.transparent,
  //                     Colors.transparent,
  //                     const Color(0xFF00103A).withValues(alpha: 0.8),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ),
  //           // Interactive badge
  //           Positioned(
  //             top: 16.h,
  //             right: 16.w,
  //             child: ClipRRect(
  //               borderRadius: BorderRadius.circular(20.r),
  //               child: BackdropFilter(
  //                 filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
  //                 child: Container(
  //                   padding: EdgeInsets.symmetric(
  //                     horizontal: 12.w,
  //                     vertical: 6.h,
  //                   ),
  //                   decoration: BoxDecoration(
  //                     color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
  //                     borderRadius: BorderRadius.circular(20.r),
  //                     border: Border.all(
  //                       color: const Color(0xFFFFD700).withValues(alpha: 0.3),
  //                       width: 1,
  //                     ),
  //                   ),
  //                   child: Row(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       Container(
  //                         width: 8.w,
  //                         height: 8.h,
  //                         decoration: const BoxDecoration(
  //                           color: Color(0xFFFFD700),
  //                           shape: BoxShape.circle,
  //                         ),
  //                       ),
  //                       SizedBox(width: 4.w),
  //                       Text(
  //                         'قصة تفاعلية',
  //                         style: TextStyle(
  //                           fontFamily: 'Tajawal',
  //                           fontSize: 12.sp,
  //                           fontWeight: FontWeight.w700,
  //                           color: const Color(0xFFFFD700),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildMetaPills() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildMetaPill(Icons.schedule, '١٠ دقائق'),
        SizedBox(width: 8.w),
        _buildMetaPill(Icons.translate, 'ثنائي اللغة'),
      ],
    );
  }

  Widget _buildMetaPill(IconData icon, String text) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color(0xFFFFD700), size: 18.sp),
              SizedBox(width: 6.w),
              Text(
                text,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFE2E8F0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      children: [
        Text(
          'قصة',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 32.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        SizedBox(height: 4.h),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFFFD700), Colors.white],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(bounds),
          child: Text(
            'يونس عليه السلام',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 36.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.only(right: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4.w,
                height: 80.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700),
                  borderRadius: BorderRadius.circular(2.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.6),
                      blurRadius: 8,
                      spreadRadius: 0,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  '"النور في ظلمات البحر." انضم إلى النبي يونس في رحلة الصبر. تعلم كيف أنقذه دعاء خالص من بطن الحوت.',
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w300,
                    color: const Color(0xFFE2E8F0).withValues(alpha: 0.9),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLearningGoals() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFF1E325A).withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(32.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 30,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background blur blob
              Positioned(
                top: -40,
                left: -40,
                child: Container(
                  width: 96.w,
                  height: 96.h,
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                    child: Container(color: Colors.transparent),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.only(bottom: 12.h),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: const Color(
                            0xFFFFFFFF,
                          ).withValues(alpha: 0.05),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.psychology,
                          color: const Color(0xFFFFD700),
                          size: 24.sp,
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          'أهداف التعلم',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  _buildGoalItem('قوة الدعاء'),
                  SizedBox(height: 12.h),
                  _buildGoalItem('الصبر'),
                  SizedBox(height: 12.h),
                  _buildGoalItem('قدرة الله'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGoalItem(String text) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFF1F5F9),
            ),
          ),
          Icon(
            Icons.check,
            color: const Color(0xFFFFD700),
            size: 20.sp,
            weight: 700,
          ),
        ],
      ),
    );
  }

  Widget _buildRewardsCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFF1E325A).withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(32.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 30,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background glow blob
              Positioned(
                right: -40,
                bottom: -40,
                child: Container(
                  width: 128.w,
                  height: 128.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.05),
                    shape: BoxShape.circle,
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                    child: Container(color: Colors.transparent),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.emoji_events,
                            color: const Color(0xFFFFD700),
                            size: 24.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'المكافآت',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Padding(
                        padding: EdgeInsets.only(right: 32.w),
                        child: Text(
                          'عند إكمال القصة',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFFCBD5E1),
                          ),
                        ),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                      child: Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFFFFFFF,
                          ).withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(24.r),
                          border: Border.all(
                            color: const Color(
                              0xFFFFFFFF,
                            ).withValues(alpha: 0.05),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 40.w,
                                  height: 40.h,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFFDE68A),
                                        Color(0xFFD97706),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFFFEF3C7),
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFFFD700,
                                        ).withValues(alpha: 0.4),
                                        blurRadius: 8,
                                        spreadRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.monetization_on,
                                      color: const Color(0xFF00103A),
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 40.w,
                                  height: 40.h,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              '+50',
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                fontFamily: 'sans-serif',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFFFFD700),
                                letterSpacing: 0.5,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              'XP',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFFCBD5E1),
                              ),
                            ),
                          ],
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
    );
  }
}

class ActionBtns extends StatelessWidget {
  const ActionBtns({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Primary button
        GestureDetector(
          onTap: () {
            context.push(RoutePaths.storyReaderScreen);
          },
          child: Container(
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700),
              borderRadius: BorderRadius.circular(32.r),
              border: Border.all(color: const Color(0xFFFFC107), width: 1),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                  blurRadius: 20,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.menu_book,
                  color: const Color(0xFF00103A),
                  size: 24.sp,
                ),
                SizedBox(width: 12.w),
                Text(
                  'قراءة القصة',
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF00103A),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12.h),
        // Secondary button
        GestureDetector(
          onTap: () {},
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF).withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(32.r),
                  border: Border.all(
                    color: const Color(0xFFFFFFFF).withValues(alpha: 0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 20,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.headphones, color: Colors.white, size: 24.sp),
                    SizedBox(width: 12.w),
                    Text(
                      'الاستماع للصوت',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
