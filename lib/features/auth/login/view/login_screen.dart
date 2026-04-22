import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/auth/login/view_model/login_cubit.dart';
import 'package:layan_plus/features/auth/model/auth_result.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';

import '../../../../../core/routing/routes.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../core/utils/spacing.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => LoginCubit(), child: const _LoginView());
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    // final isTablet = ResponsiveHelper.isTablet(context);
    final loc = AppLocalizations.of(context)!;

    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (_, current) =>
          current is LoginSuccessState ||
          current is LoginRequiresStepState ||
          current is LoginErrorState,
      listener: _handleStateChange,
      child: Scaffold(
        body: Stack(
          children: [
            _buildBackground(),
            _buildGlowCircle(
              top: -96.h,
              left: -96.w,
              size: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 256,
                tablet: 320,
              ),
              color: const Color(0xFFFFC107),
            ),
            _buildGlowCircle(
              top: MediaQuery.sizeOf(context).height * 0.5,
              right: -96.w,
              size: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 320,
                tablet: 400,
              ),
              color: Colors.blue,
            ),
            _buildBackButton(context),
            Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: ResponsiveHelper.getResponsiveValue(
                    context,
                    mobile: 24,
                    tablet: 48,
                  ).w,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const _LoginCard(),
                    Spacing.verticalXL(),
                    Text(
                      loc.copyright,
                      style: MainTextStyle.regularTextStyle(
                        fontSize: ResponsiveHelper.getResponsiveValue(
                          context,
                          mobile: 10,
                          tablet: 12,
                        ),
                        color: Colors.white.withValues(alpha: 0.3),
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getLocalizedErrorMessage(String? apiMessage, AppLocalizations? loc) {
    if (apiMessage == null || apiMessage.isEmpty) {
      return loc?.unexpectedError ?? 'An unexpected error occurred';
    }
    if (apiMessage.contains('credentials') ||
        apiMessage.contains('غير صحيحة')) {
      return loc?.invalidCredentials ?? apiMessage;
    }
    return apiMessage;
  }

  void _handleStateChange(BuildContext context, LoginState state) {
    // final cubit = LoginCubit.get(context);
    final loc = AppLocalizations.of(context);

    if (state is LoginSuccessState) {
      context.go(RoutePaths.dashBoardLayout);
      return;
    }

    if (state is LoginRequiresStepState) {
      _navigateToNextStep(context, state, loc);
      return;
    }

    if (state is LoginErrorState) {
      final displayMessage = _getLocalizedErrorMessage(state.message, loc);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(displayMessage),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
    }
  }

  void _navigateToNextStep(
    BuildContext context,
    LoginRequiresStepState state,
    AppLocalizations? loc,
  ) {
    switch (state.stepType) {
      case AuthStepType.otpVerification:
        context.push(
          RoutePaths.pinEntryScreen,
          extra: {
            'phone': state.stepData,
            'verificationType': state.verificationType,
          },
        );
        break;

      case AuthStepType.emailVerification:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              loc?.checkEmailMessage ?? 'يرجى التحقق من بريدك الإلكتروني',
            ),
            backgroundColor: Colors.orange.shade700,
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;

      case AuthStepType.profileSelection:
        context.push(
          RoutePaths.profileSelectionView,
          extra: {'childId': state.childId},
        );
        break;

      case AuthStepType.subscriptionRequired:
        context.push(RoutePaths.subscriptionPlansPage);
        break;

      case AuthStepType.none:
        context.go(RoutePaths.dashBoardLayout);
        break;
    }
  }

  Widget _buildBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.5,
          colors: [Color(0xFF172B4D), Color(0xFF051636)],
        ),
      ),
    );
  }

  Widget _buildGlowCircle({
    double? top,
    double? left,
    double? right,
    required double size,
    required Color color,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      child: Container(
        width: size.w,
        height: size.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.1),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.1),
              blurRadius: (size * 0.47).r,
              spreadRadius: (size * 0.23).r,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Positioned(
      top: 48.h,
      right: 24.w,
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Row(
          children: [
            Text(
              loc.back,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
            SizedBox(width: 8.w),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withValues(alpha: 0.8),
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginCard extends StatelessWidget {
  const _LoginCard();

  @override
  Widget build(BuildContext context) {
    final cubit = LoginCubit.get(context);
    final loc = AppLocalizations.of(context)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(40.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(maxWidth: 400.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(40.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 30.r,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          padding: EdgeInsets.all(32.w),
          child: Form(
            key: cubit.formKey,
            child: Column(
              children: [
                _buildLockIcon(),
                SizedBox(height: 24.h),
                _buildTitle(loc),
                SizedBox(height: 8.h),
                _buildSubtitle(loc),
                SizedBox(height: 40.h),
                _buildIdentifierField(cubit, loc),
                SizedBox(height: 24.h),
                _buildPasswordHeader(context, loc),
                SizedBox(height: 8.h),
                _buildPasswordField(cubit, loc),
                SizedBox(height: 40.h),
                _buildSubmitButton(cubit, context, loc),
                _buildGoogleSignInButton(cubit, context, loc),
                _buildSignUpLink(context, loc),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLockIcon() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFC107).withValues(alpha: 0.6),
            blurRadius: 12.r,
          ),
        ],
      ),
      child: Icon(Icons.lock, color: const Color(0xFFFFC107), size: 36.sp),
    );
  }

  Widget _buildTitle(AppLocalizations loc) {
    return Text(
      loc.loginButton,
      style: MainTextStyle.boldTextStyle(fontSize: 30, color: Colors.white),
    );
  }

  Widget _buildSubtitle(AppLocalizations loc) {
    return Text(
      loc.welcomeBack,
      textAlign: TextAlign.center,
      style: MainTextStyle.regularTextStyle(
        fontSize: 14,
        color: Colors.white.withValues(alpha: 0.6),
        height: 1.5,
      ),
    );
  }

  Widget _buildIdentifierField(LoginCubit cubit, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w),
          child: Text(
            loc.emailOrPhone,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        GlassTextField(
          controller: cubit.identifierController,
          hintText: 'name@example.com',
          keyboardType: TextInputType.emailAddress,
          textAlign: TextAlign.right,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return loc.thisFieldRequired;
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPasswordHeader(BuildContext context, AppLocalizations loc) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => context.push(RoutePaths.forgotPasswordView),
          child: Text(
            loc.forgotPassword,
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
              color: const Color(0xFFFFC107),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(right: 4.w),
          child: Text(
            loc.password,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(LoginCubit cubit, AppLocalizations loc) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (_, s) => s is ChangePasswordVisibilityState,
      builder: (_, _) => GlassTextField(
        controller: cubit.passwordController,
        hintText: '********',
        obscureText: !cubit.isPasswordVisible,
        textAlign: TextAlign.left,
        validator: (v) {
          if (v == null || v.isEmpty) return loc.thisFieldRequired;
          if (v.length < 6) return loc.passwordTooShort;
          return null;
        },
        suffixIcon: IconButton(
          icon: Icon(
            cubit.isPasswordVisible
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: Colors.white.withValues(alpha: 0.5),
            size: 20.sp,
          ),
          onPressed: cubit.togglePasswordVisibility,
        ),
      ),
    );
  }

  Widget _buildSubmitButton(
    LoginCubit cubit,
    BuildContext context,
    AppLocalizations loc,
  ) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (_, s) =>
          s is LoginLoadingState ||
          s is LoginErrorState ||
          s is LoginInitialState,
      builder: (_, state) {
        final isLoading =
            state is LoginLoadingState && state.method == LoginMethod.email;
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : () => cubit.loginUser(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFC107),
              foregroundColor: const Color(0xFF051636),
              disabledBackgroundColor: const Color(
                0xFFFFC107,
              ).withValues(alpha: 0.5),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              elevation: 8,
              shadowColor: const Color(0xFFFFC107).withValues(alpha: 0.4),
            ),
            child: isLoading
                ? SizedBox(
                    height: 22.h,
                    width: 22.h,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Color(0xFF051636),
                    ),
                  )
                : Text(
                    loc.loginButton,
                    style: MainTextStyle.boldTextStyle(fontSize: 18),
                  ),
          ),
        );
      },
    );
  }

  Widget _buildGoogleSignInButton(
    LoginCubit cubit,
    BuildContext context,
    AppLocalizations loc,
  ) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (_, s) => s is LoginLoadingState,
      builder: (_, state) {
        final isLoading =
            state is LoginLoadingState && state.method == LoginMethod.google;
        return Container(
          width: double.infinity,
          margin: EdgeInsets.only(top: 16.h),
          child: OutlinedButton.icon(
            onPressed: isLoading ? null : () => cubit.loginWithGoogle(),
            icon: isLoading
                ? SizedBox(
                    height: 20.h,
                    width: 20.h,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFF4285F4),
                    ),
                  )
                : Image.asset(
                    'assets/icons/google_icon.png',
                    width: 20.w,
                    height: 20.h,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.g_mobiledata,
                      color: Color(0xFF4285F4),
                      size: 24,
                    ),
                  ),
            label: Text(
              loc.loginWithGoogle,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              side: BorderSide(
                color: Colors.white.withValues(alpha: 0.3),
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSignUpLink(BuildContext context, AppLocalizations loc) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 16.h),
      child: TextButton(
        onPressed: () => context.push(RoutePaths.signUpScreen),
        child: Text(
          loc.dontHaveAccountSignUp,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }
}

class GlassTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextAlign textAlign;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  const GlassTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textAlign = TextAlign.right,
    this.suffixIcon,
    this.validator,
  });

  @override
  State<GlassTextField> createState() => _GlassTextFieldState();
}

class _GlassTextFieldState extends State<GlassTextField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: _isFocused
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: _isFocused
                  ? const Color(0xFFFFC107)
                  : Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
            boxShadow: _isFocused
                ? [
                    BoxShadow(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.2),
                      blurRadius: 8.r,
                    ),
                  ]
                : null,
          ),
          child: Focus(
            onFocusChange: (hasFocus) => setState(() => _isFocused = hasFocus),
            child: TextFormField(
              controller: widget.controller,
              obscureText: widget.obscureText,
              keyboardType: widget.keyboardType,
              textAlign: widget.textAlign,
              validator: widget.validator,
              style: MainTextStyle.regularTextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: MainTextStyle.regularTextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                suffixIcon: widget.suffixIcon,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 16.h,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;

    const spacing = 30.0;
    const radius = 1.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
