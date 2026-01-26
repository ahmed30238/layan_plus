import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/home_page/view/widgets/nav_button.dart';
import 'package:layan_plus/features/home_page/view/widgets/trending_card.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            const Color(0xFF051129).withValues(alpha: 0.5),
          ],
        ),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 32.h),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الأكثر تداولاً',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'قصص ألهمت آلاف الأطفال',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    NavButton(icon: Icons.chevron_left),
                    SizedBox(width: 8.w),
                    NavButton(icon: Icons.chevron_right),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            height: 220.h,
            child: ListView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              children: [
                TrendingCard(
                  title: 'سيف الله المسلول',
                  rating: '5.0',
                  duration: '18 دقيقة',
                  imageUrl: 'https://picsum.photos/240/128?random=1',
                  tag: 'شائع',
                  tagColor: const Color(0xFFFFC600),
                ),
                SizedBox(width: 16.w),
                TrendingCard(
                  title: 'غابة اليقين',
                  rating: '4.7',
                  duration: '10 دقائق',
                  imageUrl: 'https://picsum.photos/240/128?random=2',
                ),
                SizedBox(width: 16.w),
                TrendingCard(
                  title: 'حكمة الطيور',
                  rating: '4.8',
                  duration: '14 دقيقة',
                  imageUrl: 'https://picsum.photos/240/128?random=3',
                  tag: 'جديد',
                  tagColor: Colors.blue.shade500,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
