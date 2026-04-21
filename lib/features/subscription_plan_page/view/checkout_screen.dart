import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:layan_plus/features/subscription_plan_page/model/get_subscription_plan_retrieve_model.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_cubit.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_state.dart';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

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
  File? _selectedReceiptImage;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadPlanData();
  }

  Future<void> _loadPlanData() async {
    await context.read<SubscriptionCubit>().getSubscriptionPlanRetrieve(
      planId: widget.planId,
    );
    final cubit = context.read<SubscriptionCubit>();
    if (cubit.subscriptionPlanRetrieveModel != null) {
      setState(() {
        _planData = cubit.subscriptionPlanRetrieveModel;
      });
    }
  }

  Future<void> _pickReceiptImage() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        setState(() {
          _selectedReceiptImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        final loc = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc?.failedToPickImage ?? 'Failed to pick image'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _uploadReceipt() async {
    if (_selectedReceiptImage == null) return;

    final currencyCode = _planData?.currencyCode ?? 'SAR';
    final amount = widget.isAnnual
        ? (_planData?.priceYearly ?? widget.price)
        : (_planData?.priceMonthly ?? widget.price);

    await context.read<SubscriptionCubit>().uploadPaymentReceipt(
      plan: widget.planId,
      currencyCode: currencyCode,
      amount: double.tryParse(amount) ?? 0,
      paymentReceiptPath: _selectedReceiptImage!.path,
    );
  }

  String get _displayName => _planData?.name?.ar ?? widget.planName;
  String get _displayPrice => widget.isAnnual
      ? (_planData?.priceYearly ?? widget.price)
      : (_planData?.priceMonthly ?? widget.price);
  String get _displayCurrency =>
      _planData?.currencySymbol?.ar ?? widget.currency;
  List<String> get _displayFeatures =>
      (_planData?.featuresJson ?? []).map((e) => e.ar ?? '').toList();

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
                  padding: EdgeInsets.all(
                    ResponsiveHelper.getResponsiveValue(
                      context,
                      mobile: 24,
                      tablet: 32,
                    ).w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildUserInfo(userName, userEmail),
                      Spacing.verticalL(),
                      _buildOrderSummary(loc),
                      Spacing.verticalL(),
                      _buildInstapayPaymentDetails(loc),
                      Spacing.verticalL(),
                      _buildPaymentDetails(loc),
                      Spacing.verticalL(),
                      _buildQRCodeSection(loc),
                      Spacing.verticalL(),
                      _buildReceiptUploadSection(loc),
                      Spacing.verticalL(),
                      _buildTotalSection(loc),
                      Spacing.verticalL(),
                      _buildSubmitButton(loc),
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
              child: Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 20.sp,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Text(
            loc.checkout,
            style: MainTextStyle.boldTextStyle(
              fontSize: 18,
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
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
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
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                if (email.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    email,
                    style: MainTextStyle.regularTextStyle(
                      fontSize: 12,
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
          style: MainTextStyle.boldTextStyle(fontSize: 16, color: Colors.white),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: [
              _buildSummaryRow(loc.planName, _displayName),
              SizedBox(height: 12.h),
              _buildSummaryRow(
                loc.period,
                widget.isAnnual ? loc.annual : loc.monthly,
              ),
              SizedBox(height: 12.h),
              _buildSummaryRow(
                loc.price,
                '$_displayPrice $_displayCurrency/${widget.isAnnual ? loc.perYear : loc.perMonth}',
                isAccent: true,
              ),
            ],
          ),
        ),
        if (_displayFeatures.isNotEmpty) ...[
          SizedBox(height: 16.h),
          Text(
            loc.features,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8.h),
          ..._displayFeatures.map(
            (feature) => Padding(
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
                      style: MainTextStyle.regularTextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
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
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        Text(
          value,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 14,
            color: isAccent ? const Color(0xFFFFC107) : Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentDetails(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.bankTransferDetails,
          style: MainTextStyle.boldTextStyle(fontSize: 16, color: Colors.white),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: [
              _buildDetailRow(loc.accountName, 'Celestial Academy', loc: loc),
              SizedBox(height: 16.h),
              _buildDetailRow(
                loc.iban,
                'SA 43 0000 1234 5678 9012',
                showCopy: true,
                loc: loc,
              ),
              SizedBox(height: 16.h),
              _buildDetailRow(loc.bank, 'National Arab Bank', loc: loc),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInstapayPaymentDetails(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.paymentDetails,
          style: MainTextStyle.boldTextStyle(fontSize: 16, color: Colors.white),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.paymentMethod,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      'Instapay',
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Divider(color: Colors.white.withValues(alpha: 0.1)),
              SizedBox(height: 16.h),
              Text(
                loc.account,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'layanplus@instapay.com',
                      style: MainTextStyle.mediumTextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(
                        const ClipboardData(text: 'layanplus@instapay.com'),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(loc.copiedToClipboard),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Icon(
                      Icons.content_copy,
                      size: 18.sp,
                      color: const Color(0xFFFFC107),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Text(
                loc.amount,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Text(
                    _displayPrice,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 20,
                      color: const Color(0xFFFFC107),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    _displayCurrency,
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool showCopy = false,
    required AppLocalizations loc,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
            color: Colors.white.withValues(alpha: 0.6),
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                value,
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ),
            if (showCopy)
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: value));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(loc.copiedToClipboard),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                child: Icon(
                  Icons.content_copy,
                  size: 18.sp,
                  color: const Color(0xFFFFC107),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildQRCodeSection(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.scanQRCode,
          style: MainTextStyle.boldTextStyle(fontSize: 16, color: Colors.white),
        ),
        SizedBox(height: 16.h),
        Center(
          child: Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFC107).withValues(alpha: 0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 140.w,
                  height: 140.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: SafeNetworkImage(
                    url:
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuDCUZs11qguzEevf4Fmyo7oA77wZnbDHADf_qBoSuQlz8KdgxtpHtVUbb9S1Bels4vpfkIjFIyHZC-N-72CsuX8NakrzexDoqvrypW5afqJyOqunz6wveKojXODd-2NSOM5GwwEzasAprfhTdmXbp-hm0eGEkad-lmnfKFB1q7qWacYfeOD7qq1L3NR7yp4EREX-t7TbgbDTVpm3pTiio58tf4PO_Fc76YCNxyy3yO5NgWMR2SKDOpIo_tfEins4_t6OrkktZegZmU',
                    width: 140.w,
                    height: 140.w,
                    fit: BoxFit.contain,
                    customPlaceholder: Icon(
                      Icons.qr_code_scanner,
                      size: 80.sp,
                      color: Colors.black87,
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  loc.scanQRCodeDescription,
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReceiptUploadSection(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          loc.uploadReceipt,
          style: MainTextStyle.boldTextStyle(fontSize: 16, color: Colors.white),
        ),
        SizedBox(height: 16.h),
        GestureDetector(
          onTap: _pickReceiptImage,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                width: 2,
                style: BorderStyle.solid,
              ),
            ),
            child: _selectedReceiptImage != null
                ? Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.file(
                          _selectedReceiptImage!,
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: const Color(0xFFFFC107),
                            size: 18.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            loc.receiptSelected,
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 14,
                              color: const Color(0xFFFFC107),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        loc.tapToChangeReceipt,
                        style: MainTextStyle.regularTextStyle(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      Container(
                        width: 60.w,
                        height: 60.w,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.upload_file,
                          color: const Color(0xFFFFC107),
                          size: 28.sp,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        loc.tapToUploadReceipt,
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        loc.supportedFormats,
                        style: MainTextStyle.regularTextStyle(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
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
            style: MainTextStyle.boldTextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _displayPrice,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 28,
                  color: const Color(0xFFFFC107),
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                _displayCurrency,
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(AppLocalizations loc) {
    return BlocConsumer<SubscriptionCubit, SubscriptionState>(
      listener: (context, state) {
        if (state is PaymentUploadSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.paymentSuccess),
              backgroundColor: const Color(0xFF4CAF50),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
          context.pop();
        } else if (state is PaymentUploadErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.read<SubscriptionCubit>().paymentUploadError ??
                    loc.paymentError,
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is PaymentUploadLoadingState;
        final hasReceipt = _selectedReceiptImage != null;

        return GestureDetector(
          onTap: isLoading || !hasReceipt ? null : () => _uploadReceipt(),
          child: Container(
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              color: hasReceipt
                  ? const Color(0xFFFFD700)
                  : Colors.grey.shade600,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: hasReceipt
                  ? [
                      BoxShadow(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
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
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          hasReceipt
                              ? loc.submitReceipt
                              : loc.pleaseUploadReceipt,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 18,
                            color: const Color(0xFF050D1F),
                          ),
                        ),
                        if (hasReceipt) ...[
                          SizedBox(width: 8.w),
                          Icon(
                            Icons.check_circle,
                            color: const Color(0xFF050D1F),
                            size: 20.sp,
                          ),
                        ],
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTermsText(AppLocalizations loc) {
    return Center(
      child: Text(
        loc.termsAgreement,
        textAlign: TextAlign.center,
        style: MainTextStyle.regularTextStyle(
          fontSize: 12,
          color: Colors.white.withValues(alpha: 0.5),
          height: 1.5,
        ),
      ),
    );
  }
}
