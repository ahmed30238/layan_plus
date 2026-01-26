import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../home_page_view.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'أكثر من مجرد تطبيق..',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'رفيق تربوي',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.cyan.shade400,
              shadows: [
                Shadow(
                  blurRadius: 10,
                  color: Colors.cyan.shade400.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'ندرك تحديات العصر الرقمي، لذا صممنا Layan+ ليكون أداة تربط الوالدين بالأبناء.',
            style: TextStyle(
              fontSize: 13.sp,
              color: Colors.grey.shade400,
              height: 1.5,
            ),
          ),
          SizedBox(height: 24.h),
          StoryCard(),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: FeatureCard(
                  icon: Icons.bedtime,
                  title: 'تنبيهات النوم',
                  subtitle: 'لقراءة قصة ما قبل النوم',
                  color: Colors.indigo,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: FeatureCard(
                  icon: Icons.volunteer_activism,
                  title: 'وقت نوعي',
                  subtitle: 'تحديات عائلية مشتركة',
                  color: AppColors.emerald,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
