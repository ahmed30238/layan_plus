import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/utils/spacing.dart';
import 'package:layan_plus/features/auth/sign_up/view_model/parent_sign_up_cubit.dart';
import 'package:layan_plus/features/auth/sign_up/view_model/parent_sign_up_state.dart';

class ParentSignUpScreen extends StatelessWidget {
  const ParentSignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ParentSignUpCubit(),
      child: const _ParentSignUpView(),
    );
  }
}

class _ParentSignUpView extends StatelessWidget {
  const _ParentSignUpView();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocListener<ParentSignUpCubit, ParentSignUpState>(
      listenWhen: (_, current) =>
          current is ParentSignUpSuccessState ||
          current is ParentSignUpErrorState,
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
                    const _SignUpCard(),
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

  void _handleStateChange(BuildContext context, ParentSignUpState state) {
    if (state is ParentSignUpSuccessState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)?.signupSuccessMessage ??
                'Account created successfully!',
          ),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      context.go(RoutePaths.loginScreen);
      return;
    }

    if (state is ParentSignUpErrorState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.message),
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

class _SignUpCard extends StatelessWidget {
  const _SignUpCard();

  @override
  Widget build(BuildContext context) {
    final cubit = ParentSignUpCubit.get(context);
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
                SizedBox(height: 32.h),
                _buildNameFields(cubit, loc),
                SizedBox(height: 16.h),
                _buildEmailField(cubit, loc),
                SizedBox(height: 16.h),
                _buildUsernameField(cubit, loc),
                SizedBox(height: 16.h),
                _buildPasswordField(context, cubit, loc),
                SizedBox(height: 16.h),
                _buildConfirmPasswordField(context, cubit, loc),
                SizedBox(height: 32.h),
                _buildSubmitButton(cubit, context, loc),
                _buildLoginLink(cubit, context, loc),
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
      child: Icon(
        Icons.person_add,
        color: const Color(0xFFFFC107),
        size: 36.sp,
      ),
    );
  }

  Widget _buildTitle(AppLocalizations loc) {
    return Text(
      loc.signupTitle,
      style: MainTextStyle.boldTextStyle(fontSize: 30, color: Colors.white),
    );
  }

  Widget _buildSubtitle(AppLocalizations loc) {
    return Text(
      loc.signupSubtitle,
      textAlign: TextAlign.center,
      style: MainTextStyle.regularTextStyle(
        fontSize: 14,
        color: Colors.white.withValues(alpha: 0.6),
        height: 1.5,
      ),
    );
  }

  Widget _buildNameFields(ParentSignUpCubit cubit, AppLocalizations loc) {
    return Row(
      children: [
        Expanded(child: _buildFirstNameField(cubit, loc)),
        SizedBox(width: 16.w),
        Expanded(child: _buildLastNameField(cubit, loc)),
      ],
    );
  }

  Widget _buildFirstNameField(ParentSignUpCubit cubit, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            loc.firstName,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ),
        _GlassTextField(
          controller: cubit.firstNameController,
          hintText: loc.firstName,
          textAlign: TextAlign.right,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return loc.requiredField;
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildLastNameField(ParentSignUpCubit cubit, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            loc.lastName,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ),
        _GlassTextField(
          controller: cubit.lastNameController,
          hintText: loc.lastName,
          textAlign: TextAlign.right,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return loc.requiredField;
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildEmailField(ParentSignUpCubit cubit, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            loc.email,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ),
        _GlassTextField(
          controller: cubit.emailController,
          hintText: 'name@example.com',
          keyboardType: TextInputType.emailAddress,
          textAlign: TextAlign.right,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return loc.requiredField;
            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
            if (!emailRegex.hasMatch(v.trim())) return loc.invalidEmail;
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildUsernameField(ParentSignUpCubit cubit, AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            loc.username,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ),
        _GlassTextField(
          controller: cubit.usernameController,
          hintText: loc.usernameHint,
          textAlign: TextAlign.right,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return loc.requiredField;
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPasswordField(
    BuildContext context,
    ParentSignUpCubit cubit,
    AppLocalizations loc,
  ) {
    return BlocBuilder<ParentSignUpCubit, ParentSignUpState>(
      buildWhen: (_, s) => s is ChangePasswordVisibilityState,
      builder: (_, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
            child: Text(
              loc.password,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ),
          _GlassTextField(
            controller: cubit.passwordController,
            hintText: '********',
            obscureText: !cubit.isPasswordVisible,
            textAlign: TextAlign.left,
            validator: (v) {
              if (v == null || v.isEmpty) return loc.requiredField;
              if (v.length < 8) return loc.passwordTooShort;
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
        ],
      ),
    );
  }

  Widget _buildConfirmPasswordField(
    BuildContext context,
    ParentSignUpCubit cubit,
    AppLocalizations loc,
  ) {
    return BlocBuilder<ParentSignUpCubit, ParentSignUpState>(
      buildWhen: (_, s) => s is ChangePasswordConfirmVisibilityState,
      builder: (_, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
            child: Text(
              loc.confirmPassword,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ),
          _GlassTextField(
            controller: cubit.passwordConfirmController,
            hintText: '********',
            obscureText: !cubit.isPasswordConfirmVisible,
            textAlign: TextAlign.left,
            validator: (v) {
              if (v == null || v.isEmpty) return loc.requiredField;
              if (v != cubit.passwordController.text) {
                return loc.passwordNotMatch;
              }
              return null;
            },
            suffixIcon: IconButton(
              icon: Icon(
                cubit.isPasswordConfirmVisible
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.white.withValues(alpha: 0.5),
                size: 20.sp,
              ),
              onPressed: cubit.togglePasswordConfirmVisibility,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(
    ParentSignUpCubit cubit,
    BuildContext context,
    AppLocalizations loc,
  ) {
    return BlocBuilder<ParentSignUpCubit, ParentSignUpState>(
      buildWhen: (_, s) =>
          s is ParentSignUpLoadingState ||
          s is ParentSignUpInitialState ||
          s is ParentSignUpErrorState,
      builder: (_, state) {
        final isLoading = state is ParentSignUpLoadingState;
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : () => cubit.registerUser(context),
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
                    loc.signupButton,
                    style: MainTextStyle.boldTextStyle(fontSize: 18),
                  ),
          ),
        );
      },
    );
  }

  Widget _buildLoginLink(
    ParentSignUpCubit cubit,
    BuildContext context,
    AppLocalizations loc,
  ) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 16.h),
      child: TextButton(
        onPressed: () => context.pushReplacement(RoutePaths.loginScreen),
        child: Text(
          loc.alreadyHaveAccount,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }
}

class _GlassTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextAlign textAlign;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  const _GlassTextField({
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textAlign = TextAlign.right,
    this.suffixIcon,
    this.validator,
  });

  @override
  State<_GlassTextField> createState() => _GlassTextFieldState();
}

class _GlassTextFieldState extends State<_GlassTextField> {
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
