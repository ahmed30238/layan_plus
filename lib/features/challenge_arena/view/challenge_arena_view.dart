import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';

class ChallengeArenaScreen extends StatelessWidget {
  const ChallengeArenaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            // Background gradient blobs
            Positioned(
              top: 80.h,
              right: -40.w,
              child: Container(
                width: 300.w,
                height: 300.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.purple.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(),
                ),
              ),
            ),
            Positioned(
              bottom: 160.h,
              left: -40.w,
              child: Container(
                width: 250.w,
                height: 250.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.blue.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(),
                ),
              ),
            ),

            // Main content
            Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: Column(
                        children: [
                          SizedBox(height: 16.h),
                          _buildTitle(),
                          SizedBox(height: 32.h),
                          _buildChallengeGrid(),
                          SizedBox(height: 100.h),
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
    );
  }

  Widget _buildHeader() {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF051129).withValues(alpha: 0.7),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
          ),
          padding: EdgeInsets.only(
            top: 24.h,
            bottom: 16.h,
            left: 16.w,
            right: 16.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Coins badge
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Row(
                          children: [
                            Text(
                              '1,250',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Icon(
                              Icons.monetization_on,
                              color: const Color(0xFFFFC107),
                              size: 16.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  // User profile badge
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        padding: EdgeInsets.fromLTRB(4.w, 4.h, 12.w, 4.h),
                        child: Row(
                          children: [
                            Container(
                              width: 36.r,
                              height: 36.r,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.2),
                                ),
                              ),
                              child: ClipOval(
                                child: Image.network(
                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCp3uUPWdl75KHvxam25v0AbIBUEoLMSp4RpwiXSoeN2atmk9j-G5yfKtzeisaii_4xr5SyN9kw-21S_sM3DECC2MfR7a61P24xIk4HB4dqqnxH7KeKnlCKNNlIYpcwW03PyhKLb17TEZda-hodZe0yzzievptLsW6sKf5EK-JAzfn3DzHh6tCOst6YTtNrVY89EeAZ1JAQoNq7ik8oUbC37RBpPGg5mG3VqEbYh5u5R7eJOSnuXOA6fyq8e6IEoMZofB6OUKA7dgU',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'زيد',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // Search button
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(
                      Icons.search,
                      color: Colors.grey[300],
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'ساحة التحدي',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Icon(
              Icons.emoji_events,
              color: const Color(0xFFFFC107),
              size: 32.sp,
              shadows: [
                Shadow(
                  color: const Color(0xFFFFC107).withValues(alpha: 0.5),
                  blurRadius: 10,
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 8.h),
        SizedBox(
          width: 280.w,
          child: Text(
            'اختر لعبتك المفضلة، العب لوحدك أو تحدى العائلة!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChallengeGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16.h,
      crossAxisSpacing: 16.w,
      childAspectRatio: 1.0,
      children: [
        _buildChallengeCard(
          icon: Icons.quiz,
          title: 'مسابقة الأنبياء',
          questions: '3 أسئلة',
          type: 'خيارات',
          color: Colors.yellow,
        ),
        _buildChallengeCard(
          icon: Icons.link,
          title: 'وصل الكلمة',
          questions: '4 أسئلة',
          type: 'توصيل',
          color: Colors.cyan,
        ),
        _buildChallengeCard(
          icon: Icons.history_edu,
          title: 'ذاكرة التاريخ',
          questions: '3 أسئلة',
          type: 'بطاقات',
          color: Colors.green,
        ),
        _buildChallengeCard(
          icon: Icons.cached,
          title: 'عجلة الحظ',
          questions: '4 أسئلة',
          type: 'حظ',
          color: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildChallengeCard({
    required IconData icon,
    required String title,
    required String questions,
    required String type,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 16.w,
                  top: 16.h,
                  child: Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          color.withValues(alpha: 0.2),
                          color.withValues(alpha: 0.05),
                        ],
                      ),
                      border: Border.all(color: color.withValues(alpha: 0.2)),
                      boxShadow: [
                        BoxShadow(
                          color: color.withValues(alpha: 0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Icon(icon, color: color, size: 20.sp),
                  ),
                ),

                // Content
                Positioned(
                  right: 16.w,
                  left: 16.w,
                  bottom: 16.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          Container(
                            width: 6.r,
                            height: 6.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: color,
                              boxShadow: [
                                BoxShadow(
                                  color: color.withValues(alpha: 0.6),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            questions,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey[400],
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '•',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            type,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Glow effect
                // Positioned(
                //   right: -16.w,
                //   bottom: -16.h,
                //   child: Container(
                //     width: 80.r,
                //     height: 80.r,
                //     decoration: BoxDecoration(
                //       shape: BoxShape.circle,
                //       gradient: RadialGradient(
                //         colors: [
                //           color.withValues(alpha: 0.1),
                //           Colors.transparent,
                //         ],
                //       ),
                //     ),
                //     child: BackdropFilter(
                //       filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                //       child: Container(),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
