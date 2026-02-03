import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildGlassInput({
    required TextEditingController controller,
    required String label,
    required String placeholder,
    required IconData icon,
    required String fieldId,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFE5E7EB),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: TextField(
            controller: controller,
            obscureText: true,
            textAlign: TextAlign.left,
            style: TextStyle(color: Colors.white, fontSize: 16.sp),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: TextStyle(
                color: const Color(0xFF6B7280),
                fontSize: 16.sp,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 16.h,
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: Icon(icon, color: const Color(0xFF9CA3AF), size: 20.sp),
              ),
              suffixIconConstraints: BoxConstraints(
                minWidth: 40.w,
                minHeight: 20.h,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Container(
            constraints: BoxConstraints(maxWidth: 448.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glass Panel
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 32.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(
                      0xFF1E294F,
                    ).withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(24.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.15),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.37),
                        blurRadius: 32,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Header Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'تغيير كلمة المرور',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'قم بتحديث كلمة المرور الخاصة بك للحفاظ على أمان حسابك.',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xFFD1D5DB),
                              height: 1.5,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                      SizedBox(height: 32.h),

                      // Form Fields
                      _buildGlassInput(
                        controller: _currentPasswordController,
                        label: 'كلمة المرور الحالية',
                        placeholder: '••••••••',
                        icon: Icons.lock,
                        fieldId: 'current-password',
                      ),
                      SizedBox(height: 24.h),

                      _buildGlassInput(
                        controller: _newPasswordController,
                        label: 'كلمة المرور الجديدة',
                        placeholder: '••••••••',
                        icon: Icons.vpn_key,
                        fieldId: 'new-password',
                      ),
                      SizedBox(height: 24.h),

                      _buildGlassInput(
                        controller: _confirmPasswordController,
                        label: 'تأكيد كلمة المرور',
                        placeholder: '••••••••',
                        icon: Icons.check_circle_outline,
                        fieldId: 'confirm-password',
                      ),
                      SizedBox(height: 48.h),

                      // Submit Button
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () {
                            // Handle password change
                            final currentPassword =
                                _currentPasswordController.text;
                            final newPassword =
                                _newPasswordController.text;
                            final confirmPassword =
                                _confirmPasswordController.text;

                            // Add your validation and submission logic here
                            log('Current: $currentPassword');
                            log('New: $newPassword');
                            log('Confirm: $confirmPassword');
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 32.w,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFD700),
                              borderRadius: BorderRadius.circular(16.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: 0.2,
                                  ),
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'تحديث كلمة المرور',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0B1638),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(
                                  Icons.arrow_back,
                                  size: 16.sp,
                                  color: const Color(0xFF0B1638),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom Indicator
                SizedBox(height: 32.h),
                Center(
                  child: Container(
                    width: 120.w,
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFF9CA3AF,
                      ).withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(3.r),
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
}
