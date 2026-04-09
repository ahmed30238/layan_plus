import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import 'package:layan_plus/core/services/user_data.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userName = UserData().userName ?? 'المستخدم';
    final userAvatar = UserData().userAvatar;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: ResponsiveHelper.isTablet(context)
            ? _buildTabletLayout(context, userName, userAvatar)
            : _buildMobileLayout(context, userName, userAvatar),
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context, String userName, String? userAvatar) {
    return Stack(
      children: [
        _buildBackgroundElements(context),
        Center(
          child: Container(
            constraints: BoxConstraints(
              maxWidth: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: double.infinity,
                tablet: 700,
              ),
            ),
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: ListView(
                    padding: Spacing.paddingSymmetric(
                      horizontal: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 32),
                    ),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      Spacing.verticalL(),
                      _buildProfileCard(context, userName, userAvatar),
                      Spacing.verticalL(),
                      _buildBadgesSection(context),
                      Spacing.verticalL(),
                      _buildLeaderboard(context),
                      Spacing.verticalXL(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, String userName, String? userAvatar) {
    return Stack(
      children: [
        _buildBackgroundElements(context),
        Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: Spacing.paddingSymmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                children: [
                  SizedBox(height: 80.h),
                  _buildProfileCard(context, userName, userAvatar),
                  Spacing.verticalL(),
                  _buildBadgesSection(context),
                  Spacing.verticalL(),
                  _buildLeaderboard(context),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBackgroundElements(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);
    final scaleFactor = isTablet ? 1.3 : 1.0;

    return Stack(
      children: [
        Positioned(
          top: -50.h * scaleFactor,
          left: -50.w * scaleFactor,
          child: Container(
            width: 500.w * scaleFactor,
            height: 500.h * scaleFactor,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.blue.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: Container(),
            ),
          ),
        ),
        Positioned(
          top: 150.h * scaleFactor,
          right: -50.w * scaleFactor,
          child: Container(
            width: 400.w * scaleFactor,
            height: 400.h * scaleFactor,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.purple.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: Container(),
            ),
          ),
        ),
        Positioned(
          bottom: -50.h * scaleFactor,
          left: 80.w * scaleFactor,
          child: Container(
            width: 600.w * scaleFactor,
            height: 600.h * scaleFactor,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF10213E).withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
              child: Container(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF051628).withValues(alpha: 0.7),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.05),
                width: ResponsiveHelper.getResponsiveValue(context, mobile: 1, tablet: 1.5),
              ),
            ),
          ),
          padding: EdgeInsets.only(
            top: ResponsiveHelper.getResponsiveValue(context, mobile: 40, tablet: 52),
            bottom: ResponsiveHelper.getResponsiveValue(context, mobile: 12, tablet: 16),
            left: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 24),
            right: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildHeaderButton(context, Icons.arrow_back_rounded),
              Text(
                'ملفي الشخصي',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveValue(context, mobile: 18, tablet: 22),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              _buildHeaderButton(context, Icons.settings_rounded),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderButton(BuildContext context, IconData icon) {
    return Container(
      padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 8, tablet: 10).r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.0),
      ),
      child: Icon(
        icon,
        color: Colors.white.withValues(alpha: 0.8),
        size: ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 28).sp,
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, String userName, String? userAvatar) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: ResponsiveHelper.getResponsiveValue(context, mobile: 1, tablet: 1.5),
            ),
          ),
          padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Avatar with glow
                  Container(
                    width: 112.r,
                    height: 112.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.3),
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF051628).withValues(alpha: 0.5),
                          width: 4,
                        ),
                      ),
                      child: ClipOval(
                        child: userAvatar != null
                            ? Image.network(
                                userAvatar,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                color: Colors.grey[300],
                                child: Icon(
                                  Icons.person,
                                  size: 50.sp,
                                  color: Colors.grey[600],
                                ),
                              ),
                      ),
                    ),
                  ),
                  // Badge
                  Positioned(
                    bottom: -12.h,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFC107), Color(0xFFFFEB3B)],
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: const Color(0xFF051628),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.emoji_events_rounded,
                              color: const Color(0xFF051628),
                              size: 12.sp,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'مستكشف ٥٠',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF051628),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Edit button
                  Positioned(
                    top: 0,
                    left: -100.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.05),
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.edit_rounded,
                                color: Colors.white.withValues(alpha: 0.7),
                                size: 14.sp,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'تعديل',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Text(
                userName,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  '"أحب قراءة قصص الأنبياء وتعلّم كلمات عربية جديدة!"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey[300],
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 32.h),
              Row(
                children: [
                  Expanded(child: _buildStatCard('١,٢٥٠', 'نقاط الخبرة')),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildStatCard('٢٤', 'قصة')),
                  SizedBox(width: 12.w),
                  Expanded(child: _buildStatCard('١٢', 'شارة')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadgesSection(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.getResponsiveValue(context, mobile: 4, tablet: 8).w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 6, tablet: 8).r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 8, tablet: 10).r),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.emoji_events_rounded,
                      color: const Color(0xFFFFC107),
                      size: ResponsiveHelper.getResponsiveValue(context, mobile: 18, tablet: 22).sp,
                    ),
                  ),
                  SizedBox(width: ResponsiveHelper.getResponsiveValue(context, mobile: 8, tablet: 12).w),
                  Text(
                    'خزانة الجوائز',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Text(
                'عرض الكل',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 140.h,
          child: ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) =>
                _buildBadge(Icons.menu_book_rounded, 'دودة كتب', Colors.purple),

            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            // children: [
            //   _buildBadge(Icons.handshake_rounded, 'سيد الأخلاق', Colors.teal),
            //   _buildBadge(Icons.travel_explore_rounded, 'مستكشف', Colors.blue),
            //   _buildBadge(
            //     Icons.local_fire_department_rounded,
            //     'تتابع ٧ أيام',
            //     Colors.orange,
            //   ),
            // ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(IconData icon, String label, Color color) {
    return Container(
      width: 110.w,
      margin: EdgeInsets.only(left: 12.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            padding: EdgeInsets.all(16.r),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        color.withValues(alpha: 0.2),
                        color.withValues(alpha: 0.05),
                      ],
                    ),
                    border: Border.all(color: color.withValues(alpha: 0.3)),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.15),
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: color.withValues(alpha: 0.8),
                    size: 24.sp,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[200],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 24, tablet: 32).r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 20, tablet: 28).r),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'لوحة الصدارة',
                    style: TextStyle(
                      fontSize: ResponsiveHelper.getResponsiveValue(context, mobile: 18, tablet: 22).sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 8, tablet: 10).r),
                    ),
                    padding: EdgeInsets.all(ResponsiveHelper.getResponsiveValue(context, mobile: 4, tablet: 6).r),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveValue(context, mobile: 6, tablet: 8).r),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          child: Text(
                            'الأصدقاء',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFFFC107),
                            ),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          child: Text(
                            'الكل',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              _buildLeaderboardItem(
                '#١',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuABdUbOzg3kQcYcMQD75z48qDkqd-ej5NyIHpnvRudWvFrWjMHjOAr6MlgLSkMjRQW2XPKjRKAslXFGwcdoOg4PEEXOlN6AzIDCis5NRZVgZeG5j1xP5xWdns30fHJAgDYMe4-RmqNg9Efu8c3WbxixxCicegk94DmsWFgg86fhAnhVsUxJVMvKKl-3IfAIRnXbDlo4fjqAnF051wTJJXbH18c1BxHzgOFB88q5ERkM_dHu4jI8MZNud6UTGe3FRrUy7Dhz1Cll8hs',
                'عمر',
                '١,٤٥٠',
                false,
              ),
              SizedBox(height: 12.h),
              _buildLeaderboardItem(
                '#٢',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAkDlwmqCdytDf7PZp74TlDk0c1hayAy-NeZxvbvKb0do-34uCsJgQyzerU2NmpRstbe6xnrkXSHIqPLIs3DlQaLWj2NWdJIA_n7pttIlNsoY72BrWaso0K3BrbtRHWGVYyrHAixJZa8RrPTYn-2HPWT2uB2Mz5EjLZPAQjHL19s5hpi-Hs2JAjY3P4mdCHOcNiCepUc0SEs3czKOhtTsVRw8X3-Nul-RCd7vnc4d2mNHjLOSaGTu-GtdIlXIiTuU58mF957cqp_mA',
                'أنت',
                '١,٢٥٠',
                true,
              ),
              SizedBox(height: 12.h),
              _buildLeaderboardItem(
                '#٣',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAcD6U2M6qjJ8X98a4cZTYqZhN8kcPxXx5h2VnvTRhftpLwGJqAeyyqoDQDQCd5W93FQ4U2VFKLJHZdxDgPIBk__H8a79730JE7nTNZ1ikiWqQeZRe5GSNiZlkrU1gLR9go0CTqIzAC0QxRpV-I-49fygf1kdwKSwlB37g1vYDXtucTrefZ86k50sTxT6XHkm5BtSuh3C3wIhODz6jEj1SE-FIk807r_lnb7Q9uJcoglKPX0MkAv4FRO5iEyw9CG5NlaSmgKC0ZqP8',
                'يوسف',
                '٩٨٠',
                false,
              ),
              SizedBox(height: 20.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_rounded,
                          color: const Color(0xFFFFC107),
                          size: 18.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          'البحث عن أصدقاء',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFFFC107),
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
    );
  }

  Widget _buildLeaderboardItem(
    String rank,
    String avatar,
    String name,
    String score,
    bool isYou,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: isYou
            ? LinearGradient(
                colors: [
                  const Color(0xFFFFC107).withValues(alpha: 0.1),
                  Colors.transparent,
                ],
              )
            : null,
        borderRadius: BorderRadius.circular(16.r),
        border: isYou
            ? Border.all(color: const Color(0xFFFFC107).withValues(alpha: 0.2))
            : null,
      ),
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          SizedBox(
            width: 24.w,
            child: Text(
              rank,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: rank == '#١'
                    ? const Color(0xFFFFC107)
                    : isYou
                    ? Colors.grey[300]
                    : Colors.grey[400],
                shadows: rank == '#١'
                    ? [
                        Shadow(
                          color: const Color(0xFFFFC107).withValues(alpha: 0.5),
                          blurRadius: 8,
                        ),
                      ]
                    : null,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: isYou
                  ? Border.all(color: const Color(0xFFFFC107), width: 2)
                  : null,
            ),
            child: ClipOval(child: Image.network(avatar, fit: BoxFit.cover)),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Row(
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (isYou) ...[
                  SizedBox(width: 8.w),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
                    child: Text(
                      'أنا',
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF051628),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            score,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: isYou ? const Color(0xFFFFC107) : Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}
