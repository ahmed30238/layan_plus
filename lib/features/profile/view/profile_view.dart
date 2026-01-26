import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            // Background gradient blobs
            Positioned(
              top: -50.h,
              left: -50.w,
              child: Container(
                width: 500.w,
                height: 500.h,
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
              top: 150.h,
              right: -50.w,
              child: Container(
                width: 400.w,
                height: 400.h,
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
              bottom: -50.h,
              left: 80.w,
              child: Container(
                width: 600.w,
                height: 600.h,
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

            // Main content
            Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          SizedBox(height: 80.h),
                          _buildProfileCard(),
                          SizedBox(height: 24.h),
                          _buildBadgesSection(),
                          SizedBox(height: 24.h),
                          _buildLeaderboard(),
                          SizedBox(height: 100.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Bottom navigation
            Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomNav()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF051628).withValues(alpha: 0.7),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
          ),
          padding: EdgeInsets.only(
            top: 40.h,
            bottom: 12.h,
            left: 16.w,
            right: 16.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildHeaderButton(Icons.arrow_forward_rounded),
              Text(
                'ملفي الشخصي',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              _buildHeaderButton(Icons.settings_rounded),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.0),
      ),
      child: Icon(
        icon,
        color: Colors.white.withValues(alpha: 0.8),
        size: 24.sp,
      ),
    );
  }

  Widget _buildProfileCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          padding: EdgeInsets.all(24.r),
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
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuDZdSnLntg-npFCAOft4tsJNz3kVYNg1L6Q3ygdIRvRRk4RDFeu7Eil4IPuVYAKROGwhpxmmIqmNjZLvzNwnKTXRM2a1XT8jSVtZSRekhVCo1M3Ugslhm09z_--WIuy5v71SzZF_VkBXnBiBoCqJFzKQzBTSlJEuVzKiO59HH4a6c22LyaIKzB0fSni0zaajoaDcD80Km0RIC_crKVjwrF1YvRNlKebHQaFsLC7KS71omVtoLVvdjiD18wV3m7z57gTJ9WgZlQhH3I',
                          fit: BoxFit.cover,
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
                'ليلى أحمد',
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

  Widget _buildBadgesSection() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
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
                      size: 18.sp,
                    ),
                  ),
                  SizedBox(width: 8.w),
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
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            children: [
              _buildBadge(Icons.menu_book_rounded, 'دودة كتب', Colors.purple),
              _buildBadge(Icons.handshake_rounded, 'سيد الأخلاق', Colors.teal),
              _buildBadge(Icons.travel_explore_rounded, 'مستكشف', Colors.blue),
              _buildBadge(
                Icons.local_fire_department_rounded,
                'تتابع ٧ أيام',
                Colors.orange,
              ),
            ],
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

  Widget _buildLeaderboard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'لوحة الصدارة',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.all(4.r),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6.r),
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

  Widget _buildBottomNav() {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF051628).withValues(alpha: 0.8),
            border: Border(
              top: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
            ),
          ),
          padding: EdgeInsets.only(
            bottom: 8.h,
            top: 8.h,
            left: 24.w,
            right: 24.w,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home_rounded, 'الرئيسية', false),
              _buildNavItem(Icons.public_rounded, 'عالمي', false),
              SizedBox(
                width: 64.r,
                height: 64.r,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: -32.h,
                      left: 0,
                      right: 0,
                      child: Container(
                        width: 64.r,
                        height: 64.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFFFFC107), Color(0xFFFFEB3B)],
                          ),
                          border: Border.all(
                            color: const Color(0xFF051628),
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFFFC107,
                              ).withValues(alpha: 0.4),
                              blurRadius: 16,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.emoji_events_rounded,
                          color: const Color(0xFF051628),
                          size: 30.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _buildNavItem(Icons.print_rounded, 'المطبوعات', false),
              _buildNavItem(Icons.person_rounded, 'ملفي', true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFF2563EB) : Colors.grey[400],
          size: 24.sp,
          shadows: isActive
              ? [
                  Shadow(
                    color: const Color(0xFF2563EB).withValues(alpha: 0.5),
                    blurRadius: 8,
                  ),
                ]
              : null,
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            color: isActive ? const Color(0xFF2563EB) : Colors.grey[400],
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
