import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/features/subscription_plan_page/model/get_subscription_plan_retrieve_model.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_cubit.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_state.dart';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';

class CheckoutScreen extends StatefulWidget {
  final int planId;
  final String planName;
  final String price;
  final String currency;
  final bool isAnnual;
  final List<String> features;

  const CheckoutScreen({
    super.key,
    required this.planId,
    required this.planName,
    required this.price,
    required this.currency,
    required this.isAnnual,
    required this.features,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  GetSubscriptionPlanRetrieveModel? _planData;

  @override
  void initState() {
    super.initState();
    _loadPlanData();
  }

  Future<void> _loadPlanData() async {
    await context.read<SubscriptionCubit>().getSubscriptionPlanRetrieve(planId: widget.planId);
    final cubit = context.read<SubscriptionCubit>();
    if (cubit.subscriptionPlanRetrieveModel != null) {
      setState(() {
        _planData = cubit.subscriptionPlanRetrieveModel;
      });
    }
  }

  String get _displayName => _planData?.name?.ar ?? widget.planName;
  String get _displayPrice => widget.isAnnual 
      ? (_planData?.priceYearly ?? widget.price) 
      : (_planData?.priceMonthly ?? widget.price);
  String get _displayCurrency => _planData?.currencySymbol?.ar ?? widget.currency;
  List<String> get _displayFeatures => (_planData?.featuresJson ?? []).map((e) => e.ar ?? '').toList();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final userName = UserData().userName ?? loc.user;
    final userEmail = UserData().userEmail ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFF050D1F),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(loc),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildUserInfo(userName, userEmail),
                      Spacing.verticalL(),
                      _buildOrderSummary(loc),
                      Spacing.verticalL(),
                      _buildPaymentMethods(loc),
                      Spacing.verticalL(),
                      _buildTotalSection(loc),
                      Spacing.verticalL(),
                      _buildSubscribeButton(loc),
                      Spacing.verticalM(),
                      _buildTermsText(loc),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations loc) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Icon(Icons.arrow_forward, color: Colors.white, size: 20.sp),
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            loc.checkout,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfo(String name, String email) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50.w,
            height: 50.w,
            decoration: BoxDecoration(
              color: const Color(0xFFFFC107).withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person,
              color: const Color(0xFFFFC107),
              size: 28.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (email.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    email,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.orderSummary,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          child: Column(
            children: [
              _buildSummaryRow(loc.planName, _displayName),
              SizedBox(height: 12.h),
              _buildSummaryRow(loc.period, widget.isAnnual ? loc.annual : loc.monthly),
              SizedBox(height: 12.h),
              _buildSummaryRow(
                loc.price,
                '${_displayPrice} ${_displayCurrency}/${widget.isAnnual ? loc.perYear : loc.perMonth}',
                isAccent: true,
              ),
            ],
          ),
        ),
        if (_displayFeatures.isNotEmpty) ...[
          SizedBox(height: 16.h),
          Text(
            loc.features,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8.h),
          ..._displayFeatures.map((feature) => Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: const Color(0xFFFFC107),
                  size: 16.sp,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    feature,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isAccent = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: isAccent ? FontWeight.bold : FontWeight.w600,
            color: isAccent ? const Color(0xFFFFC107) : Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethods(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.paymentMethod,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16.h),
        _buildPaymentOption(
          icon: Icons.credit_card,
          title: loc.creditCard,
          subtitle: loc.cardSubtitle,
          isSelected: true,
        ),
        SizedBox(height: 12.h),
        _buildPaymentOption(
          icon: Icons.account_balance_wallet,
          title: loc.applePay,
          subtitle: loc.applePaySubtitle,
          isSelected: false,
        ),
        SizedBox(height: 12.h),
        _buildPaymentOption(
          icon: Icons.account_balance,
          title: loc.bankTransfer,
          subtitle: loc.bankTransferSubtitle,
          isSelected: false,
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFFFFC107).withValues(alpha: 0.1)
            : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isSelected
              ? const Color(0xFFFFC107)
              : Colors.white.withValues(alpha: 0.1),
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: Colors.white, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? const Color(0xFFFFC107) : Colors.transparent,
              border: Border.all(
                color: isSelected ? const Color(0xFFFFC107) : Colors.white.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: isSelected
                ? Icon(Icons.check, size: 14.sp, color: const Color(0xFF050D1F))
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection(AppLocalizations loc) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            loc.total,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _displayPrice,
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFFFC107),
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                _displayCurrency,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubscribeButton(AppLocalizations loc) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        final isLoading = state is SubscriptionPlanRetrieveLoadingState;

        return GestureDetector(
          onTap: isLoading ? null : () => _handleSubscribe(context, loc),
          child: Container(
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700),
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: const CircularProgressIndicator(
                        color: Color(0xFF050D1F),
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      loc.subscribeNow,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF050D1F),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  void _handleSubscribe(BuildContext context, AppLocalizations loc) {
    // Here you would integrate with payment gateway
    // For now, just show a success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(loc.processingPayment),
        backgroundColor: const Color(0xFFFFC107),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }

  Widget _buildTermsText(AppLocalizations loc) {
    return Center(
      child: Text(
        loc.termsAgreement,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12.sp,
          color: Colors.white.withValues(alpha: 0.5),
          height: 1.5,
        ),
      ),
    );
  }
}