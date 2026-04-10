import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/adventures_screen/adventures_models/get_adventures_list_model.dart';
import 'package:layan_plus/features/adventures_screen/view_model/adventures_cubit.dart';
import 'package:layan_plus/features/adventures_screen/view_model/adventures_state.dart';

import '../../../core/services/user_data.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/spacing.dart';

class AdventureSelectionScreen extends StatefulWidget {
  const AdventureSelectionScreen({super.key});

  @override
  State<AdventureSelectionScreen> createState() =>
      _AdventureSelectionScreenState();
}

class _AdventureSelectionScreenState extends State<AdventureSelectionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animationController.forward();
    context.read<AdventuresCubit>().getAdventuresList();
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
        backgroundColor: const Color(0xFF0B1120),
        body: SafeArea(
          child: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  _buildStickyHeader(),
                  SliverToBoxAdapter(child: _buildSearchBar()),
                  SliverToBoxAdapter(child: _buildTitleSection()),
                  BlocBuilder<AdventuresCubit, AdventuresState>(
                    builder: (context, state) {
                      if (state is AdventuresListLoadingState) {
                        return const SliverFillRemaining(
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFFFBBF24),
                            ),
                          ),
                        );
                      }

                      if (state is AdventuresListErrorState) {
                        final cubit = context.read<AdventuresCubit>();
                        return SliverFillRemaining(
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  cubit.adventuresListError ??
                                      'حدث خطأ غير متوقع',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 16.h),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFFBBF24),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        1000.r,
                                      ),
                                    ),
                                  ),
                                  onPressed: () => cubit.getAdventuresList(),
                                  child: Text(
                                    'إعادة المحاولة',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final adventures =
                          context
                              .read<AdventuresCubit>()
                              .adventuresListModel
                              ?.results ??
                          [];

                      if (adventures.isEmpty) {
                        return SliverFillRemaining(
                          child: Center(
                            child: Text(
                              'لا توجد مغامرات متاحة حالياً',
                              style: TextStyle(
                                color: const Color(0xFF9CA3AF),
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        );
                      }

                      return SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 48).w,
                          0,
                          ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 48).w,
                          ResponsiveHelper.getResponsiveValue(context, mobile: 120, tablet: 160).h,
                        ),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) =>
                                _buildAdventureCard(adventures[index], index),
                            childCount: adventures.length,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdventureCard(Result adventure, int index) {
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h),
      child: GestureDetector(
        onTap: () {
          context.push(
            RoutePaths.storyDetailsScreen,
            extra: {"adventureId": adventure.id},
          );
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
                  child: adventure.imageUrl != null
                      ? Image.network(
                          adventure.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: const Color(0xFF1E293B)),
                        )
                      : Container(color: const Color(0xFF1E293B)),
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
                  bottom: ResponsiveHelper.getResponsiveValue(context, mobile: 12, tablet: 16).h,
                  left: ResponsiveHelper.getResponsiveValue(context, mobile: 12, tablet: 16).w,
                  right: ResponsiveHelper.getResponsiveValue(context, mobile: 12, tablet: 16).w,
                  child: _buildGlassCardOverlay(
                    child: Padding(
                      padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 24).w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      adventure.title?.ar ?? '',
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
                                    if (adventure.subtitle?.ar != null) ...[
                                      SizedBox(height: 4.h),
                                      Text(
                                        adventure.subtitle!.ar!,
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFFD1D5DB),
                                          letterSpacing: 2,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              // Story count badge
                              if (adventure.storyCount != null)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 6.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFFBBF24,
                                    ).withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(1000.r),
                                    border: Border.all(
                                      color: const Color(
                                        0xFFFBBF24,
                                      ).withValues(alpha: 0.3),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    '${adventure.storyCount} قصة',
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFFFBBF24),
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
                                '%${adventure.progress ?? 0}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFFFBBF24),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                              Text(
                                adventure.completed == true
                                    ? '${loc.completed} ✓'
                                    : loc.completed,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: adventure.completed == true
                                      ? const Color(0xFF10B981)
                                      : Colors.white.withValues(alpha: 0.8),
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
                              child: FractionallySizedBox(
                                widthFactor: ((adventure.progress ?? 0) / 100)
                                    .clamp(0.0, 1.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFBBF24),
                                    borderRadius: BorderRadius.circular(4.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFFBBF24,
                                        ).withValues(alpha: 0.5),
                                        blurRadius: 10.r,
                                      ),
                                    ],
                                  ),
                                ),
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

  // ---- باقي الـ helper widgets زي ما هي ----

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
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 48).w,
                vertical: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 24).h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Stack(
                        children: [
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
                          Container(
                            width: 44.w,
                            height: 44.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                                width: 2,
                              ),
                              image: DecorationImage(
                                image: NetworkImage('${UserData().userAvatar}'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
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
                            UserData().userName ?? "مستخدم",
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
                  _buildGlassInput(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.monetization_on,
                            color: const Color(0xFFFBBF24),
                            size: 18.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '1,250',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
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
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 24.h),
      child: _buildGlassInput(
        child: TextField(
          textDirection: TextDirection.rtl,
          style: TextStyle(color: Colors.white, fontSize: 14.sp),
          decoration: InputDecoration(
            hintText: loc.searchHint,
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
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
      child: Column(
        children: [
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
                  ),
                ),
                TextSpan(
                  text: loc.yourAdventure,
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFFBBF24),
                    fontFamily: 'Almarai',
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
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

  Widget _buildGlassInput({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(1000.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0x661E293B),
            borderRadius: BorderRadius.circular(1000.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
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
            color: const Color(0xA60F172A),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.12),
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
