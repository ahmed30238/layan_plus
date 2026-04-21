import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF001039),
        body: Stack(
          children: [
            // Main Content
            CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 0,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  centerTitle: false,
                  toolbarHeight: 64,
                  flexibleSpace: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFF001039).withValues(alpha: 0.85),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  leading: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFFe9c400),
                    ),
                    onPressed: () {},
                  ),
                  title: Text(
                    loc.checkout,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 18,
                      color: const Color(0xFFe9c400),
                      letterSpacing: -0.5,
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.more_vert,
                        color: Color(0xFFe9c400),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      const SizedBox(height: 80),
                      TotalAmountDisplay(loc: loc),
                      const SizedBox(height: 32),
                      OrderSummarySection(loc: loc),
                      const SizedBox(height: 32),
                      PaymentDetailsSection(loc: loc),
                      const SizedBox(height: 32),
                      QRCodeSection(loc: loc),
                      const SizedBox(height: 120),
                    ]),
                  ),
                ),
              ],
            ),

            // Bottom Action Button
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      const Color(0xFF001039),
                      const Color(0xFF001039).withValues(alpha: 0.9),
                      Colors.transparent,
                    ],
                    stops: const [0, 0.7, 1],
                  ),
                ),
                child: SafeArea(
                  child: SizedBox(
                    width: double.infinity,
                    height: 64,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFe9c400), Color(0xFFffd700)],
                        ),
                        borderRadius: BorderRadius.circular(9999),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFFffd700,
                            ).withValues(alpha: 0.2),
                            blurRadius: 40,
                            spreadRadius: 0,
                            offset: const Offset(0, 20),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: const Color(0xFF3a3000),
                          shadowColor: Colors.transparent,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'لقد قمت بالتحويل',
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 18,
                                color: const Color(0xFF3a3000),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.check_circle, size: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TotalAmountDisplay extends StatelessWidget {
  final AppLocalizations loc;
  const TotalAmountDisplay({super.key, required this.loc});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          loc.totalAmount,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 12,
            color: const Color(0xFF999077),
            letterSpacing: 2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '688.85 ',
                style: MainTextStyle.boldTextStyle(
                  fontSize: 48,
                  color: const Color(0xFFffd700),
                  letterSpacing: -1.5,
                ),
              ),
              TextSpan(
                text: 'SAR',
                style: MainTextStyle.boldTextStyle(
                  fontSize: 20,
                  color: const Color(0xFFffd700),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class OrderSummarySection extends StatelessWidget {
  final AppLocalizations loc;
  const OrderSummarySection({super.key, required this.loc});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFfff6df).withValues(alpha: 0.1),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF24335d).withValues(alpha: 0.4),
            const Color(0xFF0d1d46).withValues(alpha: 0.3),
          ],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 32, sigmaY: 32),
          child: Stack(
            children: [
              // Decorative circle (top-left in LTR = top-right in RTL)
              Positioned(
                top: -48,
                left: -48,
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFffd700).withValues(alpha: 0.05),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.receipt_long,
                          color: Color(0xFFe9c400),
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          loc.orderSummary,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 18,
                            color: const Color(0xFFffe16d),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    OrderItemRow(
                      title: loc.premiumPack,
                      subtitle: loc.annualSubscription,
                      price: '799.00 SAR',
                    ),
                    const SizedBox(height: 16),
                    DiscountRow(label: loc.discount, amount: '-150.15 SAR'),
                    const SizedBox(height: 12),
                    TaxRow(label: loc.tax, amount: '40.00 SAR'),
                    const SizedBox(height: 24),
                    const DiscountCodeInput(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderItemRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;

  const OrderItemRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: const Color(0xFFdbe1ff),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 12,
                  color: const Color(0xFFd0c6ab),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Text(
          price,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: const Color(0xFFffe16d),
          ),
        ),
      ],
    );
  }
}

class DiscountRow extends StatelessWidget {
  final String label;
  final String amount;

  const DiscountRow({super.key, required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: const Color(0xFFd0c6ab),
          ),
        ),
        Text(
          amount,
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: const Color(0xFFffb4ab),
          ),
        ),
      ],
    );
  }
}

class TaxRow extends StatelessWidget {
  final String label;
  final String amount;

  const TaxRow({super.key, required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: const Color(0xFFd0c6ab),
          ),
        ),
        Text(
          amount,
          style: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: const Color(0xFFd0c6ab),
          ),
        ),
      ],
    );
  }
}

class DiscountCodeInput extends StatelessWidget {
  const DiscountCodeInput({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9999),
        color: const Color(0xFF000b2e).withValues(alpha: 0.5),
      ),
      child: Row(
        children: [
          // In RTL, the "تفعيل" button should be on the left side visually
          Padding(
            padding: const EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF293761),
                foregroundColor: const Color(0xFFffe16d),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: Text(
                loc.activate,
                style: MainTextStyle.boldTextStyle(fontSize: 12),
              ),
            ),
          ),
          Expanded(
            child: TextField(
              textAlign: TextAlign.right,
              style: MainTextStyle.regularTextStyle(
                fontSize: 14,
                color: const Color(0xFFdbe1ff),
              ),
              decoration: InputDecoration(
                hintText: loc.discountCode,
                hintStyle: MainTextStyle.regularTextStyle(
                  fontSize: 14,
                  color: const Color(0xFFd0c6ab),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentDetailsSection extends StatelessWidget {
  final AppLocalizations loc;
  const PaymentDetailsSection({super.key, required this.loc});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFfff6df).withValues(alpha: 0.1),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF24335d).withValues(alpha: 0.4),
            const Color(0xFF0d1d46).withValues(alpha: 0.3),
          ],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 32, sigmaY: 32),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.account_balance,
                      color: Color(0xFFe9c400),
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      loc.bankTransferDetails,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 18,
                        color: const Color(0xFFffe16d),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                PaymentDetailRow(
                  label: loc.accountName,
                  value: 'Celestial Academy',
                  showCopy: true,
                  loc: loc,
                ),
                const SizedBox(height: 24),
                PaymentDetailRow(
                  label: loc.iban,
                  value: 'SA 43 0000 1234 5678 9012',
                  showCopy: true,
                  loc: loc,
                ),
                const SizedBox(height: 24),
                PaymentDetailRow(
                  label: loc.bank,
                  value: 'National Arab Bank (البنك العربي الوطني)',
                  showCopy: false,
                  loc: loc,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PaymentDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showCopy;
  final AppLocalizations loc;

  const PaymentDetailRow({
    super.key,
    required this.label,
    required this.value,
    required this.showCopy,
    required this.loc,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 10,
            color: const Color(0xFFd0c6ab),
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                value,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: const Color(0xFFdbe1ff),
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
                child: const Icon(
                  Icons.content_copy,
                  size: 16,
                  color: Color(0xFFe9c400),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class QRCodeSection extends StatelessWidget {
  final AppLocalizations loc;
  const QRCodeSection({super.key, required this.loc});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const QRCodeContainer(),
        SizedBox(height: 16),
        Text(
          loc.scanQrCode,
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
            color: const Color(0xFFd0c6ab),
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class QRCodeContainer extends StatelessWidget {
  const QRCodeContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFffd700).withValues(alpha: 0.15),
              blurRadius: 50,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Stack(
          children: [
            // QR code image — replace src with your actual QR image asset/url
            SizedBox(
              width: 128,
              height: 128,
              child: SafeNetworkImage(
                url:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuDCUZs11qguzEevf4Fmyo7oA77wZnbDHADf_qBoSuQlz8KdgxtpHtVUbb9S1Bels4vpfkIjFIyHZC-N-72CsuX8NakrzexDoqvrypW5afqJyOqunz6wveKojXODd-2NSOM5GwwEzasAprfhTdmXbp-hm0eGEkad-lmnfKFB1q7qWacYfeOD7qq1L3NR7yp4EREX-t7TbgbDTVpm3pTiio58tf4PO_Fc76YCNxyy3yO5NgWMR2SKDOpIo_tfEins4_t6OrkktZegZmU',
                width: 128,
                height: 128,
                fit: BoxFit.contain,
                customPlaceholder: const Icon(
                  Icons.qr_code_scanner,
                  size: 100,
                  color: Colors.black87,
                ),
              ),
            ),
            // Subtle border overlay
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFffd700).withValues(alpha: 0.1),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
