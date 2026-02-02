import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubscriptionPlansPage extends StatefulWidget {
  const SubscriptionPlansPage({super.key});

  @override
  State<SubscriptionPlansPage> createState() => _SubscriptionPlansPageState();
}

class _SubscriptionPlansPageState extends State<SubscriptionPlansPage> {
  bool isAnnual = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050D1F),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      children: [
                        SizedBox(height: 24.h),
                        _buildTitle(),
                        SizedBox(height: 48.h),
                        _buildToggleSwitch(),
                        SizedBox(height: 48.h),
                        _buildPremiumPlan(),
                        SizedBox(height: 24.h),
                        _buildFamilyPlan(),
                        SizedBox(height: 24.h),
                        _buildBasicPlan(),
                        SizedBox(height: 48.h),
                        _buildFooter(),
                        SizedBox(height: 32.h),
                      ],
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

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1B3D).withValues(alpha: 0.8),
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Icon(Icons.arrow_forward, color: Colors.white, size: 20.sp),
          ),

          // Logo and Title
          Row(
            children: [
              Text(
                'Layan+ | لايان+',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC107),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuA-qcFbvdIsvNkMLcojTzatMikNMZYdtoOfwtcJZtxbZSXFiWIZKZvCjv_zxC-wIYkYLg3aPnpDO8OCLtlwNN-C9eXC1-lTTGja0D1zV03tSTUBwqv7ndFaTZPNzgxfX6-mP0slx4K8Z5Ic97IuO_MCkiphRRVPP_bfei-_u93R1_47pRUMEPxiXrqKuiUfhd5K0-T2QjZFZbQ_0YgcaN0BQ7U8-aP4KlNcjtXWen8UZZUVBwMsGyakvHO1s5wNKBn1jpTgDuGxtwE',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        Text(
          'خطط الاشتراك',
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFFFC107),
            letterSpacing: 2,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'استثمر في مستقبل طفلك',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          width: 280.w,
          child: Text(
            'احصل على وصول غير محدود لجميع القصص وأدوات الرقابة الأبوية المتقدمة.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleSwitch() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildToggleButton('شهري', !isAnnual),
              _buildToggleButton('سنوي', isAnnual),
            ],
          ),
        ),
        Positioned(
          top: -16.h,
          right: -8.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFC107),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: const Color(0xFF050D1F), width: 2),
            ),
            child: Text(
              'وفر ٢٠٪',
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF050D1F),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleButton(String text, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isAnnual = text == 'سنوي';
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFC107) : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? const Color(0xFF0A1B3D)
                : Colors.white.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }

  Widget _buildPremiumPlan() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.all(32.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(32.r),
            border: Border.all(
              color: const Color(0xFFFFC107).withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Text(
                'الباقة المميزة',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'الأفضل لطفل واحد.',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '٢٩٠',
                    style: TextStyle(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'ر.س / سنوياً',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              _buildFeature('وصول غير محدود لكل القصص', true),
              SizedBox(height: 16.h),
              _buildFeature('وضع عدم الاتصال (Offline)', true),
              SizedBox(height: 16.h),
              _buildFeature('أدوات رقابة أبوية متقدمة', true),
              SizedBox(height: 32.h),
              _buildSubscribeButton('اشترك الآن', true),
            ],
          ),
        ),
        Positioned(
          top: -12.h,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: const Color(0xFFFFC107),
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                'الأكثر شيوعاً',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF0A1B3D),
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFamilyPlan() {
    return Container(
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(32.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'باقة العائلة',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'للعائلات الكبيرة (حتى ٤ أطفال).',
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '٤٩٠',
                style: TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                'ر.س / سنوياً',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          SizedBox(height: 32.h),
          _buildFeature('كل مميزات الباقة المميزة', false),
          SizedBox(height: 16.h),
          _buildFeature('٤ ملفات شخصية للأطفال', false),
          SizedBox(height: 32.h),
          _buildSubscribeButton('اختر العائلة', false),
        ],
      ),
    );
  }

  Widget _buildBasicPlan() {
    return Container(
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(32.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'الباقة الأساسية',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'جيد للتجربة والبداية.',
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'مجاناً',
            style: TextStyle(
              fontSize: 30.sp,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 32.h),
          _buildFeature('٣ قصص مجانية شهرياً', false, isEnabled: true),
          SizedBox(height: 16.h),
          _buildFeature('وصول غير محدود', false, isEnabled: false),
          SizedBox(height: 32.h),
          _buildSubscribeButton('ابدأ الآن', false),
        ],
      ),
    );
  }

  Widget _buildFeature(String text, bool isPremium, {bool? isEnabled}) {
    final bool enabled = isEnabled ?? true;

    return Row(
      children: [
        Icon(
          enabled ? Icons.check_circle : Icons.circle_outlined,
          color: enabled
              ? (isPremium
                    ? const Color(0xFFFFC107)
                    : const Color(0xFFFFC107).withValues(alpha: 0.7))
              : Colors.white.withValues(alpha: 0.2),
          size: isPremium ? 20.sp : 18.sp,
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: enabled
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.4),
              decoration: enabled ? null : TextDecoration.lineThrough,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubscribeButton(String text, bool isPrimary) {
    return GestureDetector(
      onTap: () {
        // Handle subscription
      },
      child: AnimatedScale(
        scale: 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: isPrimary
                ? const Color(0xFFFFC107)
                : Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16.r),
            border: isPrimary
                ? null
                : Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 1,
                  ),
            boxShadow: isPrimary
                ? [
                    BoxShadow(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: isPrimary ? FontWeight.w800 : FontWeight.w700,
              color: isPrimary ? const Color(0xFF0A1B3D) : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Text(
          'بالاشتراك، أنت توافق على شروط الخدمة وسياسة الخصوصية الخاصة بنا.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.white.withValues(alpha: 0.4),
            height: 1.5,
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                // Handle restore purchases
              },
              child: Text(
                'استعادة المشتريات',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ),
            SizedBox(width: 24.w),
            GestureDetector(
              onTap: () {
                // Handle contact us
              },
              child: Text(
                'اتصل بنا',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
