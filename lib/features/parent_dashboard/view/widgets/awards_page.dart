import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/add_child_pop_up.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';

class ManageChildrenScreen extends StatelessWidget {
  const ManageChildrenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _BackgroundBlur(),
        SafeArea(
          child: Column(
            children: [
              _Header(),
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.getResponsiveValue(context, mobile: 20, tablet: 32).w,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: ResponsiveHelper.getResponsiveValue(context, mobile: 20, tablet: 24).h),
                      _TitleSection(),
                      SizedBox(height: ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).h),
                      _ChildCard(
                        name: 'زيد',
                        age: '8 سنوات',
                        avatar:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuAm7N_gDkJ3sy1npohoLrdkvIxR37iFXv5r68WUKOL3-wKwlzY0fZIPPI2pCF0eR_ocsLZVWmZQJ8Vlaw8ENJ0XmLwmOEbZMnYOPWarsSuGj3wNFXCjN3X_sFstnkhTdvIQnw_3IQ5zNLzfqpwSwJ53_G9M7uaKmPmvudcg5sswKJXF0rvm8Lhn-CbPNram0wYck60vZ0xu86W9mfZqc9gCM-sb1oKGTw6AkUJLsqPYW_L-bVjsWkU0mSHogghysCJ5bHrO1-WNuSA',
                        level: '5',
                        progress: 0.64,
                        current: '3200',
                        total: '5000',
                        reward: 'دراجة هوائية',
                        icon: Icons.pedal_bike,
                      ),
                      20.verticalSpace,
                      _ChildCard(
                        name: 'ليلى',
                        age: '6 سنوات',
                        avatar:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuCnnswtGDR8OnJIIH17RUwTDhIdPo3bazNuoCS_TZ9qw-AaYVxAhd5DBpL-IaEf6ADwaW5ojuj6nR66UcA8XwhMAxgzMaHm90WCKWUpzRW03b2yslQWfeCo3zPSf2uUYHe-FEQKNUu9bb4HDhxg45BVZD_ut3yl6i-WC1VUiMavJPDodizRuPqx5cdWnStdSxMo4mdGrbuVjMtINabLBqS-KefORVsV7x3u4lFOlzmJLt2Vpwc3EIQ23IX7PCLR2n2z1QA6YiNtwkc',
                        level: '3',
                        progress: 0.62,
                        current: '1250',
                        total: '2000',
                        reward: 'مجموعة تلوين',
                        icon: Icons.palette,
                      ),
                      24.verticalSpace,
                      _AddChildButton(),
                      120.verticalSpace,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ===================== Components =====================

class _BackgroundBlur extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -80.h,
          right: -40.w,
          child: _Glow(96, const Color(0x332563EB)),
        ),
        Positioned(
          bottom: 200.h,
          left: -60.w,
          child: _Glow(80, const Color(0x221E40AF)),
        ),
        Positioned(
          top: 350.h,
          right: 120.w,
          child: _Glow(64, const Color(0x22155E75)),
        ),
      ],
    );
  }
}

class _Glow extends StatelessWidget {
  final double size;
  final Color color;

  const _Glow(this.size, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _IconGlass(Icons.menu),
          Text(
            'إدارة العائلة',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Stack(
            children: [
              _IconGlass(Icons.notifications),
              Positioned(
                top: 10.h,
                left: 10.w,
                child: Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IconGlass extends StatelessWidget {
  final IconData icon;

  const _IconGlass(this.icon);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'إدارة الملفات والجوائز',
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        8.verticalSpace,
        Text(
          'حدد أهدافاً تحفيزية لكل طفل لتشجيعهم.',
          style: TextStyle(fontSize: 12.sp, color: Colors.grey),
        ),
      ],
    );
  }
}

class _ChildCard extends StatelessWidget {
  final String name, age, avatar, level, current, total, reward;
  final double progress;
  final IconData icon;

  const _ChildCard({
    required this.name,
    required this.age,
    required this.avatar,
    required this.level,
    required this.progress,
    required this.current,
    required this.total,
    required this.reward,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _ActionBtn(Icons.delete, Colors.red),
                      8.horizontalSpace,
                      _ActionBtn(Icons.edit, Colors.white),
                    ],
                  ),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            name,
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            age,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      12.horizontalSpace,
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16.r),
                            child: Image.network(
                              avatar,
                              width: 64.w,
                              height: 64.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: -4,
                            left: -4,
                            child: Container(
                              width: 24.w,
                              height: 24.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFC107),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                level,
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              16.verticalSpace,
              _ProgressSection(
                progress: progress,
                current: current,
                total: total,
                reward: reward,
                icon: icon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _ActionBtn(this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14.sp, color: color),
          4.horizontalSpace,
          Text(
            icon == Icons.delete ? 'حذف' : 'تعديل',
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressSection extends StatelessWidget {
  final double progress;
  final String current, total, reward;
  final IconData icon;

  const _ProgressSection({
    required this.progress,
    required this.current,
    required this.total,
    required this.reward,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'التقدم الحالي',
                    style: TextStyle(fontSize: 10.sp, color: Colors.grey),
                  ),
                  Text(
                    '$current / $total',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(icon, color: const Color(0xFFFFC107), size: 16.sp),
                  4.horizontalSpace,
                  Text(
                    reward,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFFFC107),
                    ),
                  ),
                ],
              ),
            ],
          ),
          12.verticalSpace,
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6.h,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFFFC107)),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddChildButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => AddChildPopup.show(context),
      child: Container(
        height: 80.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 2,
          ),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFC107),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Color(0xFF0A192F)),
              ),
              12.horizontalSpace,
              Text(
                'إضافة طفل آخر',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
