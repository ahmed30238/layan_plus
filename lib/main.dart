import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/wheel_of_luck.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LayanApp());
}

final navKey = GlobalKey<NavigatorState>();

class LayanApp extends StatelessWidget {
  const LayanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'Cairo',
            scaffoldBackgroundColor: const Color(0xFF051129),
          ),
          // home: const HomePage(),
          home: const WheelOfLuckPage(),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            // Background gradients
            _buildBackgroundGradients(),

            // Main content
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildHeader(context),
                        _buildHeroSection(),
                        SizedBox(height: 32.h),
                        _buildFeaturesSection(),
                        SizedBox(height: 32.h),
                        _buildTrendingSection(),
                        SizedBox(height: 100.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Bottom navigation
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundGradients() {
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned(
            top: -100.h,
            right: -150.w,
            child: Container(
              width: 300.w,
              height: 400.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.blue.withValues(alpha: 0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 300.h,
            left: -100.w,
            child: Container(
              width: 250.w,
              height: 400.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.indigo.shade900.withValues(alpha: 0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -50.h,
            right: 50.w,
            child: Container(
              width: 200.w,
              height: 300.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFFC600).withValues(alpha: 0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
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
          SizedBox(
            height: MediaQuery.of(navKey.currentContext ?? context).padding.top,
          ),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'Layan',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '+',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFFC600),
                        shadows: [
                          Shadow(
                            color: const Color(
                              0xFFFFC600,
                            ).withValues(alpha: 0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                GlassButton(text: 'دخول', onTap: () {}),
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
                  onTap: () {},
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

  Widget _buildHeroSection() {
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

  Widget _buildFeaturesSection() {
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
                    _buildNavButton(Icons.chevron_left),
                    SizedBox(width: 8.w),
                    _buildNavButton(Icons.chevron_right),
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

  Widget _buildNavButton(IconData icon) {
    return Container(
      width: 32.w,
      height: 32.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        color: Colors.white.withValues(alpha: 0.05),
      ),
      child: Icon(icon, size: 16.sp, color: Colors.grey.shade300),
    );
  }

  Widget _buildTrendingSection() {
    return Container();
  }

  Widget _buildBottomNav() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF051129).withValues(alpha: 0.7),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withValues(alpha: 0.08),
                  width: 1,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 30,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            padding: EdgeInsets.only(
              left: 24.w,
              right: 24.w,
              top: 12.h,
              bottom: 24.h,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                NavItem(icon: Icons.home, label: 'الرئيسية', isActive: true),
                NavItem(icon: Icons.auto_stories_outlined, label: 'المكتبة'),
                NavItem(icon: Icons.card_giftcard, label: 'باقاتنا'),
                NavItem(icon: Icons.person_outline, label: 'حسابي'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GlassButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const GlassButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFFFFC600),
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFC600).withValues(alpha: 0.3),
              blurRadius: 25,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20.sp, color: const Color(0xFF051129)),
            SizedBox(width: 8.w),
            Text(
              text,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF051129),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  const SecondaryButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20.sp, color: Colors.white),
            SizedBox(width: 8.w),
            Text(
              text,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  const StoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 256.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://picsum.photos/400/300?random=forest',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF051129).withValues(alpha: 0),
                      const Color(0xFF051129).withValues(alpha: 0.4),
                      const Color(0xFF051129),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 20.h,
              left: 20.w,
              right: 20.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            'قصة تفاعلية',
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'غابة الأسرار',
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.timer,
                              size: 14.sp,
                              color: Colors.green.shade100,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              '15 دقيقة',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.green.shade100,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              '•',
                              style: TextStyle(color: Colors.green.shade100),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'استكشاف الطبيعة',
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: Colors.green.shade100,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC600),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC600).withValues(alpha: 0.4),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.play_arrow,
                      size: 28.sp,
                      color: const Color(0xFF051129),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final MaterialColor color;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: color.shade500.withValues(alpha: 0.2),
              border: Border.all(color: color.shade400.withValues(alpha: 0.2)),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20.sp, color: color.shade300),
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade400),
          ),
        ],
      ),
    );
  }
}

class TrendingCard extends StatelessWidget {
  final String title;
  final String rating;
  final String duration;
  final String imageUrl;
  final String? tag;
  final Color? tagColor;

  const TrendingCard({
    super.key,
    required this.title,
    required this.rating,
    required this.duration,
    required this.imageUrl,
    this.tag,
    this.tagColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240.w,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 128.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(imageUrl, fit: BoxFit.cover),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            const Color(0xFF051129).withValues(alpha: 0),
                            const Color(0xFF051129).withValues(alpha: 0.6),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (tag != null)
                    Positioned(
                      top: 8.h,
                      right: 8.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color:
                              tagColor?.withValues(alpha: 0.9) ?? Colors.blue,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(
                            color: (tagColor ?? Colors.blue).withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                        child: Text(
                          tag!,
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            color: tagColor == const Color(0xFFFFC600)
                                ? const Color(0xFF051129)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 14.sp,
                          color: const Color(0xFFFFC600),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          rating,
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade200,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 14.sp,
                          color: Colors.grey.shade400,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          duration,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isActive)
          Container(
            width: 32.w,
            height: 4.h,
            margin: EdgeInsets.only(bottom: 6.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFC600),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(2.r),
                bottomRight: Radius.circular(2.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFC600).withValues(alpha: 0.8),
                  blurRadius: 15,
                ),
              ],
            ),
          ),
        Icon(
          icon,
          size: 24.sp,
          color: isActive ? const Color(0xFFFFC600) : Colors.grey.shade400,
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? const Color(0xFFFFC600) : Colors.grey.shade400,
          ),
        ),
      ],
    );
  }
}

class AppColors {
  static const MaterialColor emerald = MaterialColor(0xFF10B981, <int, Color>{
    50: Color(0xFFECFDF5),
    100: Color(0xFFD1FAE5),
    200: Color(0xFFA7F3D0),
    300: Color(0xFF6EE7B7),
    400: Color(0xFF34D399),
    500: Color(0xFF10B981),
    600: Color(0xFF059669),
    700: Color(0xFF047857),
    800: Color(0xFF065F46),
    900: Color(0xFF064E3B),
  });
}
