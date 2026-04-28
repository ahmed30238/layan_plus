import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import '../../view_model/dash_board_settings_cubit.dart';
import '../../view_model/dash_board_settings_state.dart';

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

  void _handleSubmit(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final oldPassword = _currentPasswordController.text.trim();
    final newPassword = _newPasswordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (oldPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.fillAllFields),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.passwordsDoNotMatch),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      return;
    }

    context.read<DashBoardSettingsCubit>().changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
      newPasswordConfirm: confirmPassword,
    );
  }

  Widget _buildGlassInput({
    required TextEditingController controller,
    required String label,
    required String placeholder,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            label,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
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
            style: MainTextStyle.regularTextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: MainTextStyle.regularTextStyle(
                fontSize: 16,
                color: const Color(0xFF6B7280),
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
    final loc = AppLocalizations.of(context)!;
    return BlocListener<DashBoardSettingsCubit, DashBoardSettingsState>(
      listener: (context, state) {
        if (state is ChangePasswordSuccessState) {
          final message = context
              .read<DashBoardSettingsCubit>()
              .changePasswordModel
              ?.message;
          _currentPasswordController.clear();
          _newPasswordController.clear();
          _confirmPasswordController.clear();
          final loc = AppLocalizations.of(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                message ??
                    loc?.passwordChangedSuccessfully ??
                    'Password changed successfully',
              ),
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        }
        if (state is ChangePasswordErrorState) {
          final error = context
              .read<DashBoardSettingsCubit>()
              .changePasswordError;
          final loc = AppLocalizations.of(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error ?? loc?.errorOccurred ?? 'An error occurred'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        }
      },
      child: BlocBuilder<DashBoardSettingsCubit, DashBoardSettingsState>(
        builder: (context, state) {
          final isLoading = state is ChangePasswordLoadingState;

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
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 32.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E294F).withValues(alpha: 0.6),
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
                            Text(
                              loc.changePasswordTitle,
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 24,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              loc.changePasswordDescription,
                              style: MainTextStyle.regularTextStyle(
                                fontSize: 14,
                                color: const Color(0xFFD1D5DB),
                                height: 1.5,
                              ),
                              textAlign: TextAlign.right,
                            ),
                            SizedBox(height: 32.h),
                            _buildGlassInput(
                              controller: _currentPasswordController,
                              label: loc.currentPasswordLabel,
                              placeholder: '••••••••',
                              icon: Icons.lock,
                            ),
                            SizedBox(height: 24.h),
                            _buildGlassInput(
                              controller: _newPasswordController,
                              label: loc.newPasswordLabel,
                              placeholder: '••••••••',
                              icon: Icons.vpn_key,
                            ),
                            SizedBox(height: 24.h),
                            _buildGlassInput(
                              controller: _confirmPasswordController,
                              label: loc.confirmPasswordLabel,
                              placeholder: '••••••••',
                              icon: Icons.check_circle_outline,
                            ),
                            SizedBox(height: 48.h),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: GestureDetector(
                                onTap: isLoading
                                    ? null
                                    : () => _handleSubmit(context),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 32.w,
                                    vertical: 12.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isLoading
                                        ? const Color(
                                            0xFFFFD700,
                                          ).withValues(alpha: 0.6)
                                        : const Color(0xFFFFD700),
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: isLoading
                                      ? SizedBox(
                                          width: 20.w,
                                          height: 20.h,
                                          child:
                                              const CircularProgressIndicator(
                                                color: Color(0xFF0B1638),
                                                strokeWidth: 2,
                                              ),
                                        )
                                      : Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              loc.updatePasswordButton,
                                              style:
                                                  MainTextStyle.boldTextStyle(
                                                    fontSize: 16,
                                                    color: const Color(
                                                      0xFF0B1638,
                                                    ),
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
        },
      ),
    );
  }
}
