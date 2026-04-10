import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/add_child_pop_up.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/navigation_cubit.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';

import '../../../core/images/images.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/spacing.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        body: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topRight,
              radius: 1.5,
              colors: [Color(0xFF1E3A8A), Color(0xFF0F172A), Color(0xFF0B1120)],
              stops: [0.0, 0.4, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Main Content
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(
                    top: 100.h,
                    left: 20.w,
                    right: 20.w,
                    bottom: 100.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Header Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'نظرة عامة',
                            style: TextStyle(
                              fontSize: 30.sp,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'إليك ما يحدث مع تعلم أطفالك.',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      GlassButton(
                        onTap: () {
                          AddChildPopup.show(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_rounded,
                              color: const Color(0xFF111827),
                              size: 24.sp,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'إضافة ملف طفل',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Total Reading Time Card
                      GlassCard(
                        borderColor: const Color(0xFF60A5FA),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.r),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF3B82F6,
                                    ).withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(
                                    Icons.schedule_rounded,
                                    color: const Color(0xFF93C5FD),
                                    size: 28.sp,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF10B981,
                                    ).withValues(alpha: 0.2),
                                    border: Border.all(
                                      color: const Color(
                                        0xFF10B981,
                                      ).withValues(alpha: 0.3),
                                    ),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.trending_up_rounded,
                                        color: const Color(0xFF10B981),
                                        size: 12.sp,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        '+12%',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF10B981),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'إجمالي وقت القراءة',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFFD1D5DB),
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'دقيقة',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  '٢٠',
                                  style: TextStyle(
                                    fontSize: 30.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'ساعة',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  '١٤',
                                  style: TextStyle(
                                    fontSize: 30.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'من الأسبوع الماضي',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Two Column Stats
                      Row(
                        children: [
                          Expanded(
                            child: GlassCard(
                              height: 180.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8.r),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFF97316,
                                      ).withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Icon(
                                      Icons.local_fire_department_rounded,
                                      color: const Color(0xFFFDBF77),
                                      size: 28.sp,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'سلسلة التتابع',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFFD1D5DB),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.baseline,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Text(
                                            'يوم',
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: const Color(0xFF9CA3AF),
                                            ),
                                          ),
                                          SizedBox(width: 4.w),
                                          Text(
                                            '١٢',
                                            style: TextStyle(
                                              fontSize: 30.sp,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFF10B981,
                                          ).withValues(alpha: 0.2),
                                          border: Border.all(
                                            color: const Color(
                                              0xFF10B981,
                                            ).withValues(alpha: 0.3),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                        child: Text(
                                          'الأفضل: 15 يوم',
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            color: const Color(0xFF10B981),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: GlassCard(
                              height: 180.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8.r),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFFA855F7,
                                      ).withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Icon(
                                      Icons.menu_book_rounded,
                                      color: const Color(0xFFD8B4FE),
                                      size: 28.sp,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'القصص المكتملة',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFFD1D5DB),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        '٢٤',
                                        style: TextStyle(
                                          fontSize: 30.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFFA855F7,
                                          ).withValues(alpha: 0.2),
                                          border: Border.all(
                                            color: const Color(
                                              0xFFA855F7,
                                            ).withValues(alpha: 0.3),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                        child: Text(
                                          '٣ جديدة هذا الأسبوع',
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            color: const Color(0xFFD8B4FE),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      // Children Section
                      GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'الأطفال',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                ChildAvatar(
                                  imageUrl:
                                      'https://lh3.googleusercontent.com/aida-public/AB6AXuCXpbDuP5bptbYioQuSFv4Leqf5JgFbutrT20CfFGIpPp4jO47ddNMFWumE8zbZwNU9KT1oZb7GTanrSCFHPszdaN3DECF-kfRXvGu06O9uPk8GedN5TXQ5xnUSl7w4TcQbuNKsPqcx0HhTw6FuQM824mUR-X66Jkfi9JYvLf36wXJyuxgVbgV1WhIaY2ovlzkgNzZjU99NTadmTvfoyv6tMerfnRAJQHgjAi8O-PBTsWhnUheTejE-5WcFNhX4_yGgHcK9RPZBbpM',
                                  name: 'ليان',
                                  isActive: true,
                                ),
                                SizedBox(width: 12.w),
                                ChildAvatar(
                                  imageUrl:
                                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBz-wHcU5CAGX8MysTCXMPLH4biDSmr0ut8IL3Ur_St1XLD1w-vg9mCVJQgPL5V2vJpBFO5jS8wZDMLLyVsqgvi3zCkkL384IDjoU-yFItrw5r0NvuvHRHYQtJepDRpilJJ5OM3NRhQsMT2CZugxPXkyx10d3yKB2Ka1TGpEDTLege5uO8AWnJQRNobZUPTAptdTLiP1WOT8VSS-VRWFhua2vFrlNwa_orTCBeNmr5OiWczGMwrjFqsKh-_CBBTkvgjdtwI-KGVFQA',
                                  name: 'عمر',
                                  isActive: false,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Fixed Header
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.4),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24.r),
                        bottomRight: Radius.circular(24.r),
                      ),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 48.w,
                                  height: 48.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFFFFC107),
                                      width: 2,
                                    ),
                                    image: const DecorationImage(
                                      image: NetworkImage(
                                        'https://lh3.googleusercontent.com/aida-public/AB6AXuAIDgmLLAb6H3ATZHW_MllGfyg4uOjadk0Gd0cFMj5Esz5SMjiZagbjhwVT7QQzsZq_92DqAgMzlQH2_m7yN8E8NAguIxtiUpxQG77W2Zdv8UlUzlDQodzwhTuRalYA-eEoufhp-02fuc7HSQmasrLmNfUMUwb6g-lm6pqIOkjkdsW4eOxtTtksHvAvVUnG4jcWkl3f4UJhC3QdGydyaUIyh_zvblmP_5KSP0gupDmFC90cFY8ttjAdp3MxlkOaw6JgHXQImcr1yco',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 12.w,
                                    height: 12.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xFF111827),
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'أحمد ح.',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'خطة العائلة',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Image.asset(
                              MyImages.logo(),
                              width: 50.w,
                              height: 50.h,
                            ),

                            SizedBox(width: 16.w),
                            Stack(
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.notifications_rounded,
                                    color: const Color(0xFFD1D5DB),
                                    size: 24.sp,
                                  ),
                                  onPressed: () {},
                                ),
                                Positioned(
                                  top: 8.h,
                                  right: 8.w,
                                  child: Container(
                                    width: 8.w,
                                    height: 8.w,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFEF4444),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom Navigation
            ],
          ),
        ),
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;
  final double? height;

  const GlassCard({
    super.key,
    required this.child,
    this.borderColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.1),
            Colors.white.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.37),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (borderColor != null)
            Positioned(
              top: -20.h,
              left: 0,
              right: 0,
              child: Container(
                height: 4.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [borderColor!, const Color(0xFFA855F7)],
                  ),
                ),
              ),
            ),
          child,
        ],
      ),
    );
  }
}

class GlassButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const GlassButton({super.key, required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFC107).withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                blurRadius: 15,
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

class ChildAvatar extends StatelessWidget {
  final String imageUrl;
  final String name;
  final bool isActive;

  const ChildAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48.w,
          height: 48.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 2,
            ),
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
              colorFilter: isActive
                  ? null
                  : ColorFilter.mode(
                      Colors.grey.withValues(alpha: 0.5),
                      BlendMode.saturation,
                    ),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          name,
          style: TextStyle(
            fontSize: 12.sp,
            color: isActive ? const Color(0xFFD1D5DB) : const Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}

class DashBoardNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final int index;

  const DashBoardNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<DashBoardBottomNavCubit>().changeTab(index);
      },
      child: SizedBox(
        width: 64.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFFFFC107).withValues(alpha: 0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: isActive
                    ? const Color(0xFFFFC107)
                    : const Color(0xFF9CA3AF),
                size: 20.sp,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? Colors.white : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
