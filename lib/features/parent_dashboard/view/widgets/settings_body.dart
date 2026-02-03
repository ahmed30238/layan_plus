import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/images/images.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/settings_tabbar.dart';
import '../../view_model/dash_board_settings_cubit.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<DashBoardSettingsCubit>();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0A1935),
                  Color(0xFF0f2547),
                  Color(0xFF050d1e),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          // Decorative blurred circles
          Positioned(
            top: -80.h,
            left: -80.w,
            child: Container(
              width: 288.w,
              height: 288.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.shade600.withValues(alpha: 0.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade600.withValues(alpha: 0.2),
                    blurRadius: 80.r,
                    spreadRadius: 20.r,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: -80.w,
            child: Container(
              width: 384.w,
              height: 384.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.indigo.shade900.withValues(alpha: 0.4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.shade900.withValues(alpha: 0.4),
                    blurRadius: 100.r,
                    spreadRadius: 20.r,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 270.h,
            left: 94.w,
            child: Container(
              width: 160.w,
              height: 160.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFC107).withValues(alpha: 0.05),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.05),
                    blurRadius: 60.r,
                    spreadRadius: 10.r,
                  ),
                ],
              ),
            ),
          ),
          // Main content
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          _buildUserCard(),
                          SizedBox(height: 8.h),
                          _buildTitle(),
                          SizedBox(height: 16.h),
                          SettingsTabBar(),
                          SizedBox(height: 16.h),
                          BlocBuilder(
                            bloc: cubit,
                            builder: (context, state) =>
                                cubit.dashBoardCurrentPage,
                          ),

                          SizedBox(height: 24.h),
                          // _buildFooter(),
                          SizedBox(height: 32.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Right side - notification icon
          Stack(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.notifications,
                  color: Colors.white.withValues(alpha: 0.8),
                  size: 24.sp,
                ),
              ),
              Positioned(
                top: 8.h,
                right: 8.w,
                child: Container(
                  width: 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF0A1935),
                      width: 1.5.w,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Center - Logo
          Image.asset(MyImages.logo(), width: 50.w, height: 50.h),
          // Left side - menu icon
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.menu,
              color: Colors.white.withValues(alpha: 0.8),
              size: 24.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E294B).withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.37),
            blurRadius: 32.r,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // User info
                Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(
                                0xFFFFC107,
                              ).withValues(alpha: 0.5),
                              width: 2.w,
                            ),
                            image: const DecorationImage(
                              image: NetworkImage(
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuC4wvWrgq_KBMpdeCa_YZYB4P1FyCI2AoswT3MPwtVKJgZMIS-FhoJt5Zw1lz9NY1mMGkeQN45dvamnJSRe0IAvfrJoQ5aIxmC_1Snw6nX3s9DAquyRryhIeR44uT7Q1Pa0aNKd2tkhFxNjgp_M6Cs6DTfwW1gdZYGS7q66QEOiHA4xoHv9qv0_aNrzJtUg0d6SBhwMvOrQ4Zv4Qr7nWqBBaK_3rUdkzl-IS_HtIbwGYFfyNYRGpWByf37v1HZ2nMFORh2Bgg0_NTA',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFF0A1935),
                                width: 2.w,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'أحمد ح.',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFF3F4F6),
                          ),
                        ),
                        Text(
                          'خطة العائلة',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // Dashboard button
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    'لوحة التحكم',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFFFFC107).withValues(alpha: 0.8),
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

  Widget _buildTitle() {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الإعدادات',
            style: TextStyle(
              fontSize: 30.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'إدارة حساب العائلة وتفضيلات التطبيق',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w300,
              color: Colors.blue.shade200.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
