import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/images/images.dart';
import 'package:layan_plus/features/subscription_plan_page/model/get_subscription_plans_list_model.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_cubit.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_state.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

class SubscriptionPlansPage extends StatefulWidget {
  const SubscriptionPlansPage({super.key});

  @override
  State<SubscriptionPlansPage> createState() => _SubscriptionPlansPageState();
}

class _SubscriptionPlansPageState extends State<SubscriptionPlansPage> {
  bool isAnnual = true;

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionCubit>().getSubscriptionPlansList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050D1F),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: ResponsiveHelper.isTablet(context)
              ? _buildTabletLayout()
              : _buildMobileLayout(),
        ),
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Column(
      children: [
        _buildHeader(),
        Expanded(child: _buildPlansContent(isTablet: true)),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildHeader(),
        Expanded(child: _buildPlansContent(isTablet: false)),
      ],
    );
  }

  Widget _buildPlansContent({required bool isTablet}) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (state is SubscriptionPlansListLoadingState) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFC107)),
          );
        }

        if (state is SubscriptionPlansListErrorState) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 48,
                    tablet: 56,
                  ).sp,
                ),
                Spacing.verticalM(),
                Text(
                  'حدث خطأ في تحميل الخطط',
                  style: MainTextStyle.regularTextStyle(
                    fontSize: ResponsiveHelper.getResponsiveValue(
                      context,
                      mobile: 16,
                      tablet: 20,
                    ),
                    color: Colors.white,
                  ),
                ),
                Spacing.verticalM(),
                GestureDetector(
                  onTap: () {
                    context
                        .read<SubscriptionCubit>()
                        .getSubscriptionPlansList();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 24,
                        tablet: 32,
                      ).w,
                      vertical: ResponsiveHelper.getResponsiveValue(
                        context,
                        mobile: 12,
                        tablet: 16,
                      ).h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107),
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 12,
                          tablet: 16,
                        ).r,
                      ),
                    ),
                    child: Text(
                      'إعادة المحاولة',
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: const Color(0xFF050D1F),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        final plans =
            context
                .read<SubscriptionCubit>()
                .subscriptionPlansListModel
                ?.results ??
            [];

        if (plans.isEmpty) {
          return Center(
            child: Text(
              'لا توجد خطط اشتراك حالياً',
              style: MainTextStyle.regularTextStyle(
                fontSize: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 16,
                  tablet: 20,
                ),
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          );
        }

        return _buildPlansList(plans, isTablet);
      },
    );
  }

  Widget _buildPlansList(List<Result> plans, bool isTablet) {
    final horizontalPadding = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 24,
      tablet: 48,
    );
    final isGrid = isTablet && plans.length > 2;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding.w),
        child: isGrid ? _buildGridLayout(plans) : _buildListLayout(plans),
      ),
    );
  }

  Widget _buildListLayout(List<Result> plans) {
    return Column(
      children: [
        Spacing.verticalL(),
        _buildTitle(),
        Spacing.verticalXL(),
        _buildToggleSwitch(),
        Spacing.verticalXL(),
        ...plans.map(
          (plan) => Padding(
            padding: EdgeInsets.only(
              bottom: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 24,
                tablet: 32,
              ).h,
            ),
            child: _buildPlanCard(plan),
          ),
        ),
        Spacing.verticalXL(),
        _buildFooter(),
        Spacing.verticalL(),
      ],
    );
  }

  Widget _buildGridLayout(List<Result> plans) {
    return Column(
      children: [
        Spacing.verticalL(),
        _buildTitle(),
        Spacing.verticalXL(),
        _buildToggleSwitch(),
        Spacing.verticalXL(),
        Wrap(
          spacing: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 0,
            tablet: 24,
          ).w,
          runSpacing: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 24,
            tablet: 32,
          ).h,
          alignment: WrapAlignment.center,
          children: plans
              .map(
                (plan) => SizedBox(
                  width: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: double.infinity,
                    tablet: 300,
                  ),
                  child: _buildPlanCard(plan),
                ),
              )
              .toList(),
        ),
        Spacing.verticalXL(),
        _buildFooter(),
        Spacing.verticalL(),
      ],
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
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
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
              child: Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 20.sp,
              ),
            ),
          ),
          Row(
            children: [
              Image.asset(
                MyImages.logo(),
                width: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 30,
                  tablet: 40,
                ).w,
                height: ResponsiveHelper.getResponsiveValue(
                  context,
                  mobile: 30,
                  tablet: 40,
                ).h,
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
                  child: SafeNetworkImage(
                    url:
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
          style: MainTextStyle.boldTextStyle(
            fontSize: 12,
            color: const Color(0xFFFFC107),
            letterSpacing: 2,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'استثمر في مستقبل طفلتك',
          textAlign: TextAlign.center,
          style: MainTextStyle.boldTextStyle(
            fontSize: 28,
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
            style: MainTextStyle.regularTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
        ),
        SizedBox(height: 8.h),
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
              style: MainTextStyle.boldTextStyle(
                fontSize: 10,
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
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: isSelected
                ? const Color(0xFF0A1B3D)
                : Colors.white.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard(Result plan) {
    final isPopular = plan.isPopular ?? false;
    final isFree = plan.isFree ?? false;
    final price = isAnnual
        ? (plan.priceYearly ?? '0')
        : (plan.priceMonthly ?? (isFree ? '0' : '0'));
    final currency = plan.currencySymbol?.ar ?? 'ر.س';
    final period = isAnnual ? 'سنوياً' : 'شهرياً';
    final features = plan.featuresJson ?? [];
    final planName = plan.name?.ar ?? 'باقة';

    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(32.r),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: EdgeInsets.all(32.w),
              decoration: BoxDecoration(
                color: isPopular
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(32.r),
                border: Border.all(
                  color: isPopular
                      ? const Color(0xFFFFC107).withValues(alpha: 0.3)
                      : Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    planName,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                  if (plan.description?.ar != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      plan.description!.ar!,
                      style: MainTextStyle.regularTextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        isFree ? 'مجاناً' : price,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 36,
                          color: Colors.white,
                        ),
                      ),
                      if (!isFree) ...[
                        SizedBox(width: 4.w),
                        Text(
                          '$currency / $period',
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 14,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 32.h),
                  ...features.asMap().entries.map((entry) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 16.h),
                      child: _buildFeature(entry.value.ar ?? '', isPopular),
                    );
                  }),
                  SizedBox(height: 32.h),
                  _buildSubscribeButton(
                    plan,
                    isFree ? 'ابدأ الآن' : 'اشترك الآن',
                    !isFree,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (isPopular)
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
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 11,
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

  Widget _buildFeature(String text, bool isPremium) {
    return Row(
      children: [
        Icon(
          Icons.check_circle,
          color: isPremium
              ? const Color(0xFFFFC107)
              : const Color(0xFFFFC107).withValues(alpha: 0.7),
          size: 20.sp,
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            text,
            style: MainTextStyle.regularTextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubscribeButton(Result plan, String text, bool isPrimary) {
    final isAnnual = this.isAnnual;
    final price = isAnnual
        ? (plan.priceYearly ?? '0')
        : (plan.priceMonthly ?? (plan.isFree == true ? '0' : '0'));
    final currency = plan.currencySymbol?.ar ?? 'ر.س';
    final features = (plan.featuresJson ?? []).map((e) => e.ar ?? '').toList();

    return GestureDetector(
      onTap: () {
        context.push(
          RoutePaths.checkoutScreen,
          extra: {
            'planId': plan.id,
            'planName': plan.name?.ar ?? 'باقة',
            'price': price,
            'currency': currency,
            'isAnnual': isAnnual,
            'features': features,
          },
        );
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
            style: MainTextStyle.boldTextStyle(
              fontSize: 18,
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
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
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
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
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
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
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
