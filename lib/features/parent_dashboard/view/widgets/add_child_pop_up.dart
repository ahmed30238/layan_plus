import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/children_state.dart';

class AddChildPopup extends StatefulWidget {
  const AddChildPopup({super.key});

  @override
  State<AddChildPopup> createState() => _AddChildPopupState();

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (context) => const AddChildPopup(),
    );
  }
}

class _AddChildPopupState extends State<AddChildPopup> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController(text: '6');
  final TextEditingController _rewardNameController = TextEditingController();
  final TextEditingController _rewardPointsController = TextEditingController(
    text: '400',
  );

  final List<String> _animals = ['🦊', '🐼', '🐰', '🐶', '🐱', '🦁'];
  final List<String> _selectedAnimals = [];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _rewardNameController.dispose();
    _rewardPointsController.dispose();
    super.dispose();
  }

  void _toggleAnimal(String animal) {
    setState(() {
      if (_selectedAnimals.contains(animal)) {
        _selectedAnimals.remove(animal);
      } else if (_selectedAnimals.length < 3) {
        _selectedAnimals.add(animal);
      }
    });
  }

  Widget _buildGlassInput({
    required TextEditingController controller,
    String? hintText,
    TextAlign textAlign = TextAlign.right,
    TextInputType? keyboardType,
    double? fontSize,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        textAlign: textAlign,
        keyboardType: keyboardType,
        style: MainTextStyle.regularTextStyle(
          fontSize: fontSize ?? 16,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: MainTextStyle.regularTextStyle(
            fontSize: fontSize ?? 16,
            color: const Color(0xFF475569),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Stack(
        children: [
          // Background blur circles
          Positioned(
            top: -50.h,
            right: -50.w,
            child: Container(
              width: 200.w,
              height: 200.h,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -50.h,
            left: -50.w,
            child: Container(
              width: 200.w,
              height: 200.h,
              decoration: BoxDecoration(
                color: const Color(0xFFFFC629).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 100.h,
            left: 50.w,
            child: Container(
              width: 150.w,
              height: 150.h,
              decoration: BoxDecoration(
                color: Colors.indigo.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Main Content
          Container(
            constraints: BoxConstraints(maxWidth: 400.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF111827).withValues(alpha: 0.75),
                  const Color(0xFF1F2937).withValues(alpha: 0.75),
                ],
              ),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 50,
                  offset: const Offset(0, 25),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'إضافة طفل جديد',
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Icon(
                          Icons.face,
                          color: const Color(0xFFFFC629),
                          size: 24.sp,
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h),

                    // Name and Age Row
                    Row(
                      children: [
                        // Age Field
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(right: 4.w),
                                child: Text(
                                  'العمر',
                                  style: MainTextStyle.mediumTextStyle(
                                    fontSize: 14,
                                    color: const Color(0xFF94A3B8),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              _buildGlassInput(
                                controller: _ageController,
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 16.w),
                        // Name Field
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(right: 4.w),
                                child: Text(
                                  'الاسم',
                                  style: MainTextStyle.mediumTextStyle(
                                    fontSize: 14,
                                    color: const Color(0xFF94A3B8),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              _buildGlassInput(
                                controller: _nameController,
                                hintText: loc.writeName,
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),

                    // Reward Goal Section
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF78350F).withValues(alpha: 0.1),
                        border: Border.all(
                          color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          // Section Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'تحديد هدف الجائزة',
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFFFFC629),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Icon(
                                Icons.emoji_events,
                                color: const Color(0xFFFFC629),
                                size: 18.sp,
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),

                          // Reward Inputs
                          Row(
                            children: [
                              // Reward Points
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(right: 4.w),
                                      child: Text(
                                        'نقاط الهدف',
                                        style: MainTextStyle.regularTextStyle(
                                          fontSize: 12,
                                          color: const Color(0xFF94A3B8),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    _buildGlassInput(
                                      controller: _rewardPointsController,
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.left,
                                      fontSize: 14.sp,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 16.w),
                              // Reward Name
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(right: 4.w),
                                      child: Text(
                                        'اسم الجائزة (مثلاً: دراجة)',
                                        style: MainTextStyle.regularTextStyle(
                                          fontSize: 12,
                                          color: const Color(0xFF94A3B8),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    _buildGlassInput(
                                      controller: _rewardNameController,
                                      hintText: loc.optional,
                                      textAlign: TextAlign.right,
                                      fontSize: 14.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // Animal Selection Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(right: 4.w),
                          child: Text(
                            'رمز دخول الطفل (اختر 3 حيوانات)',
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 14,
                              color: const Color(0xFFCBD5E1),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Center(
                          child: Text(
                            _selectedAnimals.isEmpty
                                ? 'لم يتم اختيار رمز بعد'
                                : _selectedAnimals.join(' '),
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 12,
                              color: _selectedAnimals.isEmpty
                                  ? const Color(0xFF475569)
                                  : Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),

                        // Animal Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 6,
                                crossAxisSpacing: 8.w,
                                mainAxisSpacing: 8.h,
                                childAspectRatio: 1,
                              ),
                          itemCount: _animals.length,
                          itemBuilder: (context, index) {
                            final animal = _animals[index];
                            final isSelected = _selectedAnimals.contains(
                              animal,
                            );

                            return GestureDetector(
                              onTap: () => _toggleAnimal(animal),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.05),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(
                                            0xFFFFC629,
                                          ).withValues(alpha: 0.5)
                                        : Colors.white.withValues(alpha: 0.05),
                                    width: isSelected ? 2 : 1,
                                  ),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Center(
                                  child: Text(
                                    animal,
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 24,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 28.h),

                    // Action Buttons
                    Row(
                      children: [
                        // Cancel Button
                        Expanded(
                          child: GestureDetector(
                            onTap: () => context.pop(),
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.05),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.1),
                                ),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Center(
                                child: Text(
                                  'إلغاء',
                                  style: MainTextStyle.mediumTextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        // Add Button
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              final name = _nameController.text.trim();
                              final age = _ageController.text.trim();
                              if (name.isNotEmpty) {
                                context.read<ChildrenCubit>().addChild(
                                  name: name,
                                  age: age.isNotEmpty ? '$age سنوات' : null,
                                );
                              }
                              context.pop();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFC629),
                                borderRadius: BorderRadius.circular(12.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFF59E0B,
                                    ).withValues(alpha: 0.2),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  'إضافة',
                                  style: MainTextStyle.boldTextStyle(
                                    fontSize: 16,
                                    color: const Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
