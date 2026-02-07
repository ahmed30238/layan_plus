import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';

import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';

class AdventureSelectionScreen extends StatefulWidget {
  const AdventureSelectionScreen({super.key});

  @override
  State<AdventureSelectionScreen> createState() =>
      _AdventureSelectionScreenState();
}

class _AdventureSelectionScreenState extends State<AdventureSelectionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<AdventureCard> adventures = [
    AdventureCard(
      titleAr: 'الآداب والأخلاق',
      titleEn: 'MANNERS',
      progress: 5,
      icon: Icons.spa,
      iconColor: Color(0xFFFBBF24),
      progressColor: Color(0xFFFBBF24),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD3AaWhtgbPq5ncmnXIMc2xLX0z4h5D7SuwL4KE4vzsGTJ58BVnqM3dYty6GsQTHZWIeYrbwUMcCZAHwU4vl9JD-bK6O4S5fCO-CJ87IVqEvVCO-sfXoAHR0iKyGaBt8LHIoLxJRgrOh5TtWZavhy43GQSo1h-scdXfGv6y4ieNdN1-xxa2KaVrYLxGTJ9NB_mt96d-Hc6_gE9xMquMznq-y-lQAUEG25f0snLEeTXnKrnU8rNL8Kr-R-uEnAXbfBaG5pZMnp_Xq74',
    ),
    AdventureCard(
      titleAr: 'الصحابة الكرام',
      titleEn: 'SAHABA',
      progress: 78,
      icon: Icons.account_balance,
      iconColor: Color(0xFFFBBF24),
      progressColor: Color(0xFFFBBF24),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCulha9G6ZqsXqndSloywHNhzTJPPO15uyrKLniTIYcLD_yCxUiFU5swY_jNXYZIaKigEycO0CgocbE7kjK-OfmVPTIZB4Vx8yRhb7KbKG080meCq_CfUmLVEirmEi3jwKnadqQjtfmDG7jIjaWoafpUEioxeQ_TF_2bADVCLwvPEKUj7V9lKDVfIS1nGR_M_tS-kbQvve_m_LZNMfB1TmRYJ_3Gcilr6SDm1WKkrs4KwURQktIPO5VZyKAQvjOOM14-iGeWoAgSCU',
    ),
    AdventureCard(
      titleAr: 'قصص الأنبياء',
      titleEn: 'PROPHETS',
      progress: 12,
      icon: Icons.cloud,
      iconColor: Color(0xFF60A5FA),
      progressColor: Color(0xFF60A5FA),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAWHE7jnzfyPnhAOxJw8sTONLALik032B5sCkm-altpmMjsABCGKfxDNC8yCvevV71DLL2jDRRdcCo3YafP2FZmU6sNVZ0rR2cw6v-p4eCHFzxFW6FADqQzXaxtwXj8UN_C8cM_kx-DHjBj6HQb6u3lgqnbOnmdW8qErUQdQHtf5qQqNF5r7UQr6nSGvkvawT-kLUYXIae-OH4ueaQIJgdH24FAIut7wUgShJU3r5JOviiBhwoPXw4s8ejfZlPrCEL3BHAwzY2vNHM',
    ),
    AdventureCard(
      titleAr: 'السيرة النبوية',
      titleEn: 'SEERAH',
      progress: 45,
      icon: Icons.history_edu,
      iconColor: Color(0xFFF59E0B),
      progressColor: Color(0xFFF59E0B),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDGG2_KbGQ41_0PPC4j6lowTXlQiZfV8BG2RDS719zZq4tyQj92nvDRHtqGM2UdG-iEN8LZWjRcPR-sCGJYCT83COjCr28q0i3tI0iFkXZKAvTLAAzcnFe92E8s0KdnddqyrWY2eUPO50j8rw6cOtRCxKjOWOcqRh3YeW1_NLLjXRZ5g30oSc5L9TMAt_3Yl8reDlxRnC8U--MtyGhui7LSssQ8kehEU92TTfFVG3BrCylpNUrQ1lvY7-4-VaJoWudSaV4aj3hIvDc',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0B1120), // background-dark
        body: SafeArea(
          child: Stack(
            children: [
              CustomScrollView(
                physics: BouncingScrollPhysics(),
                slivers: [
                  _buildStickyHeader(),

                  SliverToBoxAdapter(child: _buildSearchBar()),

                  SliverToBoxAdapter(child: _buildTitleSection()),

                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 120.h),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return _buildAdventureCard(adventures[index], index);
                      }, childCount: adventures.length),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStickyHeader() {
    return SliverAppBar(
      pinned: true,
      backgroundColor: const Color(0xFF0B1120).withValues(alpha: 0.8),
      elevation: 0,
      toolbarHeight: 75.h,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0B1120).withValues(alpha: 0.8),
              border: Border(
                bottom: BorderSide(
                  color: Colors.white.withValues(alpha: 0.05),
                  width: 1.w,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // User profile
                  Row(
                    children: [
                      Stack(
                        children: [
                          // Glow effect
                          Container(
                            width: 44.w,
                            height: 44.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFFFBBF24,
                                  ).withValues(alpha: 0.2),
                                  blurRadius: 12.r,
                                  spreadRadius: 4.r,
                                ),
                              ],
                            ),
                          ),
                          // Avatar
                          Container(
                            width: 44.w,
                            height: 44.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                                width: 2,
                              ),
                              image: const DecorationImage(
                                image: NetworkImage(
                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAbkZ_wXmRdHHQfM4UcrDMgUrUF7x7_u1w2NurbIO_1Hvpnk1WqYmCCsudxw7HwjykK5j4ukM783m5mYgCXge-6Erf6hjHbjJyjjL-uy1McNBmsQB1ga6OkL95bypeUSEQ3Oh58nSo1y45yDLFUo_UaW27AaqdXt5v4kGsKsdPWQjeKeO8Koq6gEWUazyIIx8mxp6CZHbSknQEFKfB2w2z74S73juNPp2p86-52IsXzGWimp7eSH0KrKLcZOx3IuB78cpPbmSyWPnY',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // Online indicator
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 14.w,
                              height: 14.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF0B1120),
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'مرحباً يا بطل',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: const Color(0xFF9CA3AF),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'زيد',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Coins display
                  _buildGlassInput(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFFFBBF24,
                                  ).withValues(alpha: 0.3),
                                  blurRadius: 8.r,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.monetization_on,
                              color: const Color(0xFFFBBF24),
                              size: 18.sp,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '1,250',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontFamily: 'Nunito',
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 24.h),
      child: _buildGlassInput(
        child: TextField(
          textDirection: TextDirection.rtl,
          style: TextStyle(color: Colors.white, fontSize: 14.sp),
          decoration: InputDecoration(
            hintText: 'ابحث عن قصص، عوالم، أو شارات...',
            hintStyle: TextStyle(
              color: const Color(0xFF9CA3AF),
              fontSize: 14.sp,
            ),
            prefixIcon: Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: Icon(
                Icons.search,
                color: const Color(0xFF9CA3AF),
                size: 20.sp,
              ),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
      child: Column(
        children: [
          // Main title
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'اختر ',
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    fontFamily: 'Almarai',
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8.r,
                      ),
                    ],
                  ),
                ),
                TextSpan(
                  text: 'مغامرتك',
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFFBBF24),
                    fontFamily: 'Almarai',
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8.r,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),

          // English subtitle
          Text(
            'Choose Your Adventure',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFBBF24).withValues(alpha: 0.9),
              fontFamily: 'Nunito',
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 12.h),

          // Description
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              'انطلق في رحلة عبر المعرفة. اختر بوابة للبدء في استكشاف التاريخ العريق والتعاليم السامية.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF9CA3AF),
                height: 1.5,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdventureCard(AdventureCard adventure, int index) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: GestureDetector(
        onTap: () {
          context.push(RoutePaths.storyDetailsScreen);
        },
        child: Container(
          height: 320.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 30.r,
                offset: Offset(0, 10.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32.r),
            child: Stack(
              children: [
                // Background image
                Positioned.fill(
                  child: Image.network(
                    adventure.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(color: const Color(0xFF1E293B));
                    },
                  ),
                ),

                // Gradient overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ),

                // Content card at bottom
                Positioned(
                  bottom: 12.h,
                  left: 12.w,
                  right: 12.w,
                  child: _buildGlassCardOverlay(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title and icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      adventure.titleAr,
                                      style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.3,
                                            ),
                                            blurRadius: 4.r,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      adventure.titleEn,
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFFD1D5DB),
                                        fontFamily: 'Nunito',
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 40.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                  color: adventure.iconColor.withValues(
                                    alpha: 0.2,
                                  ),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: adventure.iconColor.withValues(
                                      alpha: 0.2,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                child: ClipOval(
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                      sigmaX: 4,
                                      sigmaY: 4,
                                    ),
                                    child: Icon(
                                      adventure.icon,
                                      color: adventure.iconColor,
                                      size: 18.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),

                          // Progress section
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '%${adventure.progress}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: adventure.progressColor,
                                  fontFamily: 'Nunito',
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.3,
                                      ),
                                      blurRadius: 4.r,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),

                          // Progress bar
                          Container(
                            height: 8.h,
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF374151,
                              ).withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(4.r),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.05),
                                width: 1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.r),
                              child: Stack(
                                children: [
                                  BackdropFilter(
                                    filter: ImageFilter.blur(
                                      sigmaX: 4,
                                      sigmaY: 4,
                                    ),
                                    child: Container(),
                                  ),
                                  FractionallySizedBox(
                                    widthFactor: adventure.progress / 100,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: adventure.progressColor,
                                        borderRadius: BorderRadius.circular(
                                          4.r,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: adventure.progressColor
                                                .withValues(alpha: 0.5),
                                            blurRadius: 10.r,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassInput({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(1000.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0x661E293B), // rgba(30, 41, 59, 0.4)
            borderRadius: BorderRadius.circular(1000.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 12.r,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildGlassCardOverlay({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xA60F172A), // rgba(15, 23, 42, 0.65)
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 32.r,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class AdventureCard {
  final String titleAr;
  final String titleEn;
  final int progress;
  final IconData icon;
  final Color iconColor;
  final Color progressColor;
  final String imageUrl;

  AdventureCard({
    required this.titleAr,
    required this.titleEn,
    required this.progress,
    required this.icon,
    required this.iconColor,
    required this.progressColor,
    required this.imageUrl,
  });
}
