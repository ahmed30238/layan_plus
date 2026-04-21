import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';
import 'package:layan_plus/features/challenge_arena/model/challenge_card_model.dart';
import 'dart:ui';

import 'package:layan_plus/features/challenge_arena/view/widgets/challenge_card.dart';

import '../../../core/routing/routes.dart';
import '../../../core/utils/responsive_helper.dart';

class ChallengeArenaScreen extends StatelessWidget {
  const ChallengeArenaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userName = UserData().userName ?? 'مستخدم';
    final userAvatar = UserData().userAvatar;
    // final isTablet = ResponsiveHelper.isTablet(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 80,
                  tablet: 100,
                ).h,
                right: -ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 40,
                  tablet: 60,
                ).w,
                child: Container(
                  width: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 300,
                    tablet: 400,
                  ).w,
                  height: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 300,
                    tablet: 400,
                  ).h,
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
                bottom: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 160,
                  tablet: 200,
                ).h,
                left: -ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 40,
                  tablet: 60,
                ).w,
                child: Container(
                  width: 250.w,
                  height: 250.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.blue.withValues(alpha: 0.15),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(),
                  ),
                ),
              ),
              Column(
                children: [
                  _buildHeader(userName, userAvatar),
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
      ),
    );
  }

  Widget _buildHeader(String userName, String? userAvatar) {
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
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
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
                                child: SafeNetworkImage(
                                  url: userAvatar,
                                  fit: BoxFit.cover,
                                  customPlaceholder: Container(
                                    color: Colors.grey[300],
                                    child: Icon(
                                      Icons.person,
                                      size: 20.sp,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              userName,
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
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
              style: MainTextStyle.boldTextStyle(
                fontSize: 28,
                color: Colors.white,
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
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.grey[400]!,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChallengeGrid() {
    return GridView.builder(
      itemBuilder: (context, index) => ChallengeCard(
        model: challengeCardsList[index],
        onTap: () => context.push(
          RoutePaths.quizSelectionScreen,
          extra: challengeCardsList[index].title,
        ),
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 16.w,
        childAspectRatio: 1.0,
      ),
      itemCount: challengeCardsList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
    );
  }
}
