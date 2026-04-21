import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';
import '../../view_model/dash_board_settings_cubit.dart';
import '../../view_model/dash_board_settings_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();

    // populate controllers once profile is loaded
    final profile = context.read<DashBoardSettingsCubit>().getProfileModel;
    if (profile != null) {
      _firstNameController.text = profile.firstName ?? '';
      _lastNameController.text = profile.lastName ?? '';
      _emailController.text = profile.email ?? '';
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return BlocListener<DashBoardSettingsCubit, DashBoardSettingsState>(
      listener: (context, state) {
        // Populate fields when profile loads
        if (state is GetProfileSuccessState) {
          final profile = context
              .read<DashBoardSettingsCubit>()
              .getProfileModel;
          _firstNameController.text = profile?.firstName ?? '';
          _lastNameController.text = profile?.lastName ?? '';
          _emailController.text = profile?.email ?? '';
        }
        // Show success snackbar on update
        if (state is UpdateProfileSettingsSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc?.changesSaved ?? 'Changes saved'),
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        }
        if (state is UpdateProfileSettingsErrorState) {
          final error = context
              .read<DashBoardSettingsCubit>()
              .updateProfileSettingsError;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                error ??
                    (loc?.unexpectedErrorOccurred ??
                        'An unexpected error occurred'),
              ),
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
          final cubit = context.read<DashBoardSettingsCubit>();
          final profile = cubit.getProfileModel;
          final isLoading = state is GetProfileLoadingState;
          final isSaving = state is UpdateProfileSettingsLoadingState;

          return Container(
            margin: EdgeInsets.only(bottom: 55.h),
            decoration: BoxDecoration(
              color: const Color(0xFF1E294B).withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(24.r),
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
              borderRadius: BorderRadius.circular(24.r),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: isLoading
                    ? SizedBox(
                        height: 200.h,
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFFFFC107),
                          ),
                        ),
                      )
                    : Stack(
                        children: [
                          Positioned(
                            top: -40.h,
                            right: -40.w,
                            child: Container(
                              width: 128.w,
                              height: 128.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(
                                  0xFFFFC107,
                                ).withValues(alpha: 0.1),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(24.w),
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    'تحديث الملف الشخصي',
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 24.h),

                                // Avatar
                                Stack(
                                  children: [
                                    Container(
                                      width: 96.w,
                                      height: 96.h,
                                      padding: EdgeInsets.all(4.w),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(
                                            0xFFFFC107,
                                          ).withValues(alpha: 0.4),
                                          width: 2.w,
                                        ),
                                      ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: getSafeDecorationImage(
                                            profile?.avatar ??
                                                'https://lh3.googleusercontent.com/aida-public/AB6AXuAQy-ZRZyYiLWiyglOZGi2bbFZToYaQhnNoqoo5lFtinetMyLhsjnv8vImeJZaERqkhzc0dcR4l7CfhFUgkVRHJo--crhwg4-og9m-jSCj1MJ6qce75bWcUtKQWjPhPFdrp-UhE8mmvq7JzGYxc9-oT3C1GnRGdmcUCascio6qbqofSrUnxzkSJeo6wtQBBaWorDPLBcUs-ZTT5OBXUssQ6q6Qfsk2sKK3oK-kb4N8vC0GBoCN0eDhu8IXJJCwFbilnf_B9CTHZaSE',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                        padding: EdgeInsets.all(6.w),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFFFC107),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.edit,
                                          size: 14.sp,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  'صورة الحساب',
                                  style: MainTextStyle.mediumTextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  'يدعم JPG, PNG بحد أقصى 5 ميج',
                                  style: MainTextStyle.regularTextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                                SizedBox(height: 32.h),

                                // Name fields
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'الاسم الأول',
                                            style:
                                                MainTextStyle.mediumTextStyle(
                                                  fontSize: 14,
                                                  color: Colors.blue.shade100,
                                                ),
                                          ),
                                          SizedBox(height: 8.h),
                                          _buildTextField(_firstNameController),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 16.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'اسم العائلة',
                                            style:
                                                MainTextStyle.mediumTextStyle(
                                                  fontSize: 14,
                                                  color: Colors.blue.shade100,
                                                ),
                                          ),
                                          SizedBox(height: 8.h),
                                          _buildTextField(_lastNameController),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h),

                                // Email field
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'البريد الإلكتروني',
                                      style: MainTextStyle.mediumTextStyle(
                                        fontSize: 14,
                                        color: Colors.blue.shade100,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    _buildEmailField(_emailController),
                                  ],
                                ),
                                SizedBox(height: 32.h),

                                // Save button
                                Container(
                                  width: double.infinity,
                                  height: 48.h,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFFFC107),
                                        Color(0xFFFFD54F),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: isSaving
                                          ? null
                                          : () {
                                              final firstName =
                                                  _firstNameController.text
                                                      .trim();
                                              final lastName =
                                                  _lastNameController.text
                                                      .trim();
                                              if (firstName.isNotEmpty ||
                                                  lastName.isNotEmpty) {
                                                context
                                                    .read<
                                                      DashBoardSettingsCubit
                                                    >()
                                                    .updateProfileSettings(
                                                      language: 'ar',
                                                      notificationsEnabled:
                                                          true,
                                                    );
                                              }
                                            },
                                      borderRadius: BorderRadius.circular(12.r),
                                      child: Center(
                                        child: isSaving
                                            ? const SizedBox(
                                                width: 20,
                                                height: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                      color: Color(0xFF0f172a),
                                                      strokeWidth: 2,
                                                    ),
                                              )
                                            : Text(
                                                'حفظ التغييرات',
                                                style:
                                                    MainTextStyle.boldTextStyle(
                                                      fontSize: 16,
                                                      color: const Color(
                                                        0xFF0f172a,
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
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0f172a).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        style: MainTextStyle.regularTextStyle(
          fontSize: 14,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
          border: InputBorder.none,
          hintStyle: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: Colors.grey.shade500,
          ),
        ),
      ),
    );
  }

  Widget _buildEmailField(TextEditingController controller) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0f172a).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.left,
        style: MainTextStyle.regularTextStyle(
          fontSize: 14,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
          border: InputBorder.none,
          suffixIcon: Icon(
            Icons.mail,
            color: Colors.grey.shade500,
            size: 18.sp,
          ),
          hintStyle: MainTextStyle.regularTextStyle(
            fontSize: 14,
            color: Colors.grey.shade500,
          ),
        ),
      ),
    );
  }
}
