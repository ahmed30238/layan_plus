import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/images/images.dart';

import '../../../../core/routing/routes.dart';
import '../home_page_view.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF051129),
            const Color(0xFF081633),
            const Color(0xFF051129),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24.r),
          bottomRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(MyImages.logo(), width: 60.w, height: 40.h),
                  ],
                ),
                GlassButton(
                  text: 'دخول',
                  onTap: () {
                    context.push(RoutePaths.profileSelectionView);
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade500.withValues(alpha: 0.1),
                    border: Border.all(
                      color: Colors.blue.shade400.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.diversity_1,
                        size: 14.sp,
                        color: Colors.blue.shade200,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        'سفير الوقت النوعي للعائلة',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.blue.shade200,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'اجعل اجتماعكم',
                  style: TextStyle(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
                Text(
                  'أجمل حول الهاتف',
                  style: TextStyle(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFFFC600),
                    height: 1.2,
                    shadows: [
                      Shadow(
                        color: const Color(0xFFFFC600).withValues(alpha: 0.4),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Text(
                  'نحول وقت الشاشة إلى وقت نوعي. قصص تفاعلية، تحديات عائلية، وقيم إسلامية تجمعكم معاً.',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.blue.shade100.withValues(alpha: 0.7),
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 24.h),
                PrimaryButton(
                  text: 'ابدأ الرحلة العائلية',
                  icon: Icons.rocket_launch,
                  onTap: () {
                    context.push("/profile_selection_screen");
                  },
                ),
                SizedBox(height: 12.h),
                SecondaryButton(
                  text: 'جولة للزوار',
                  icon: Icons.explore,
                  onTap: () {},
                ),
              ],
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
