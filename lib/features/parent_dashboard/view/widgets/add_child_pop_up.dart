import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/children_state.dart';
import 'package:layan_plus/features/children/model/get_children_available_animals_model.dart';
import 'package:layan_plus/features/children/repo/get_children_available_animals_repo.dart';

class AddChildPopup extends StatefulWidget {
  const AddChildPopup({super.key});

  @override
  State<AddChildPopup> createState() => _AddChildPopupState();

  static Future<void> show(BuildContext context) {
    final childrenCubit = context.read<ChildrenCubit>();
    return showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (dialogContext) => BlocProvider.value(
        value: childrenCubit,
        child: const AddChildPopup(),
      ),
    );
  }
}

class _AddChildPopupState extends State<AddChildPopup> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _displayNameController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();

  String _selectedGender = 'M';
  // final List<String> _selectedAnimalCodes = [];
  // List<GetChildrenAvailableAnimalsModel> _availableAnimals = [];
  // bool _isLoadingAnimals = true;

  @override
  void initState() {
    super.initState();
    // _loadAvailableAnimals();
  }

  // Future<void> _loadAvailableAnimals() async {
  //   try {
  //     final animals =
  //         await GetChildrenAvailableAnimalsRepo.getAvailableAnimals();
  //     setState(() {
  //       _availableAnimals = animals
  //           .where((a) => a.isAvailable == true)
  //           .toList();
  //       _isLoadingAnimals = false;
  //     });
  //   } catch (e) {
  //     setState(() {
  //       _isLoadingAnimals = false;
  //     });
  //   }
  // }

  @override
  void dispose() {
    _nameController.dispose();
    _displayNameController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }
  //
  // void _toggleAnimal(String code) {
  //   setState(() {
  //     if (_selectedAnimalCodes.contains(code)) {
  //       _selectedAnimalCodes.remove(code);
  //     } else if (_selectedAnimalCodes.length < 3) {
  //       _selectedAnimalCodes.add(code);
  //     }
  //   });
  // }

  Future<void> _selectBirthDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 6)),
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      lastDate: DateTime.now().subtract(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFFFFC629),
              onPrimary: Color(0xFF111827),
              surface: Color(0xFF1F2937),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _birthDateController.text = picked.toIso8601String().split('T')[0];
      });
    }
  }

  Widget _buildGlassInput({
    required TextEditingController controller,
    String? hintText,
    TextAlign textAlign = TextAlign.right,
    TextInputType? keyboardType,
    double? fontSize,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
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
    return BlocConsumer<ChildrenCubit, ChildrenState>(
      listener: (context, state) {
        if (state is ChildAdded) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.childAddedSuccess),
              backgroundColor: const Color(0xFF10B981),
            ),
          );
          context.pop();
        } else if (state is ChildAddingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: const Color(0xFFEF4444),
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ChildAdding;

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
                              loc.addNewChild,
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

                        // Name Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Text(
                                loc.name,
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
                        SizedBox(height: 16.h),

                        // Display Name Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Text(
                                loc.displayNameLabel,
                                style: MainTextStyle.mediumTextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            _buildGlassInput(
                              controller: _displayNameController,
                              hintText: loc.displayNameHint,
                              textAlign: TextAlign.right,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // Birth Date Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Text(
                                loc.birthDateLabel,
                                style: MainTextStyle.mediumTextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            _buildGlassInput(
                              controller: _birthDateController,
                              hintText: loc.birthDateHint,
                              textAlign: TextAlign.right,
                              readOnly: true,
                              onTap: _selectBirthDate,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),

                        // Gender Selection
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 4.w),
                              child: Text(
                                loc.genderLabel,
                                style: MainTextStyle.mediumTextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () =>
                                        setState(() => _selectedGender = 'M'),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 12.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _selectedGender == 'M'
                                            ? const Color(
                                                0xFFFFC629,
                                              ).withValues(alpha: 0.2)
                                            : Colors.white.withValues(
                                                alpha: 0.05,
                                              ),
                                        border: Border.all(
                                          color: _selectedGender == 'M'
                                              ? const Color(0xFFFFC629)
                                              : Colors.white.withValues(
                                                  alpha: 0.1,
                                                ),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          12.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          loc.male,
                                          style: MainTextStyle.mediumTextStyle(
                                            fontSize: 14,
                                            color: _selectedGender == 'M'
                                                ? const Color(0xFFFFC629)
                                                : Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () =>
                                        setState(() => _selectedGender = 'F'),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 12.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _selectedGender == 'F'
                                            ? const Color(
                                                0xFFFFC629,
                                              ).withValues(alpha: 0.2)
                                            : Colors.white.withValues(
                                                alpha: 0.05,
                                              ),
                                        border: Border.all(
                                          color: _selectedGender == 'F'
                                              ? const Color(0xFFFFC629)
                                              : Colors.white.withValues(
                                                  alpha: 0.1,
                                                ),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          12.r,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          loc.female,
                                          style: MainTextStyle.mediumTextStyle(
                                            fontSize: 14,
                                            color: _selectedGender == 'F'
                                                ? const Color(0xFFFFC629)
                                                : Colors.white,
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
                        SizedBox(height: 20.h),

                        // Animal Selection Section
                        // Column(
                        //   crossAxisAlignment: CrossAxisAlignment.end,
                        //   children: [
                        //     Padding(
                        //       padding: EdgeInsets.only(right: 4.w),
                        //       child: Text(
                        //         loc.childPin,
                        //         style: MainTextStyle.mediumTextStyle(
                        //           fontSize: 14,
                        //           color: const Color(0xFFCBD5E1),
                        //         ),
                        //       ),
                        //     ),
                        //     SizedBox(height: 12.h),
                        //     Center(
                        //       child: Text(
                        //         _selectedAnimalCodes.isEmpty
                        //             ? loc.noPinSelected
                        //             : _selectedAnimalCodes.join(' '),
                        //         style: MainTextStyle.regularTextStyle(
                        //           fontSize: 12,
                        //           color: _selectedAnimalCodes.isEmpty
                        //               ? const Color(0xFF475569)
                        //               : Colors.white,
                        //         ),
                        //       ),
                        //     ),
                        //     SizedBox(height: 8.h),
                        //
                        //     if (_isLoadingAnimals)
                        //       const Center(
                        //         child: CircularProgressIndicator(
                        //           color: Color(0xFFFFC629),
                        //         ),
                        //       )
                        //     else if (_availableAnimals.isEmpty)
                        //       Center(
                        //         child: Text(
                        //           loc.noAnimalsAvailable,
                        //           style: MainTextStyle.regularTextStyle(
                        //             fontSize: 12,
                        //             color: const Color(0xFF475569),
                        //           ),
                        //         ),
                        //       )
                        //     else
                        //       GridView.builder(
                        //         shrinkWrap: true,
                        //         physics: const NeverScrollableScrollPhysics(),
                        //         gridDelegate:
                        //             SliverGridDelegateWithFixedCrossAxisCount(
                        //               crossAxisCount: 6,
                        //               crossAxisSpacing: 8.w,
                        //               mainAxisSpacing: 8.h,
                        //               childAspectRatio: 1,
                        //             ),
                        //         itemCount: _availableAnimals.length,
                        //         itemBuilder: (context, index) {
                        //           final animal = _availableAnimals[index];
                        //           final isSelected = _selectedAnimalCodes
                        //               .contains(animal.code);
                        //
                        //           return GestureDetector(
                        //             onTap: () =>
                        //                 _toggleAnimal(animal.code ?? ''),
                        //             child: Container(
                        //               decoration: BoxDecoration(
                        //                 color: Colors.white.withValues(
                        //                   alpha: 0.05,
                        //                 ),
                        //                 border: Border.all(
                        //                   color: isSelected
                        //                       ? const Color(
                        //                           0xFFFFC629,
                        //                         ).withValues(alpha: 0.5)
                        //                       : Colors.white.withValues(
                        //                           alpha: 0.05,
                        //                         ),
                        //                   width: isSelected ? 2 : 1,
                        //                 ),
                        //                 borderRadius: BorderRadius.circular(
                        //                   12.r,
                        //                 ),
                        //               ),
                        //               child: Center(
                        //                 child: Text(
                        //                   animal.code ?? '',
                        //                   style: MainTextStyle.boldTextStyle(
                        //                     fontSize: 24,
                        //                   ),
                        //                 ),
                        //               ),
                        //             ),
                        //           );
                        //         },
                        //       ),
                        //   ],
                        // ),
                        // SizedBox(height: 28.h),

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
                                      color: Colors.white.withValues(
                                        alpha: 0.1,
                                      ),
                                    ),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      loc.cancelButton,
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
                                onTap: isLoading
                                    ? null
                                    : () {
                                        final name = _nameController.text
                                            .trim();
                                        final displayName =
                                            _displayNameController.text.trim();
                                        final birthDate = _birthDateController
                                            .text
                                            .trim();

                                        if (name.isEmpty) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                loc.validationEnterName,
                                              ),
                                              backgroundColor: const Color(
                                                0xFFEF4444,
                                              ),
                                            ),
                                          );
                                          return;
                                        }

                                        if (birthDate.isEmpty) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                loc.validationSelectBirthDate,
                                              ),
                                              backgroundColor: const Color(
                                                0xFFEF4444,
                                              ),
                                            ),
                                          );
                                          return;
                                        }

                                        // if (_selectedAnimalCodes.length != 3) {
                                        //   ScaffoldMessenger.of(
                                        //     context,
                                        //   ).showSnackBar(
                                        //     SnackBar(
                                        //       content: Text(
                                        //         loc.validationSelect3Animals,
                                        //       ),
                                        //       backgroundColor: const Color(
                                        //         0xFFEF4444,
                                        //       ),
                                        //     ),
                                        //   );
                                        //   return;
                                        // }

                                        final body = {
                                          'name': name,
                                          'display_name': displayName.isNotEmpty
                                              ? displayName
                                              : name,
                                          'birth_date': birthDate,
                                          'gender': _selectedGender,
                                          // 'animal_code': _selectedAnimalCodes,
                                        };

                                        context
                                            .read<ChildrenCubit>()
                                            .createChild(body);
                                      },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 14.h),
                                  decoration: BoxDecoration(
                                    color: isLoading
                                        ? const Color(0xFF6B7280)
                                        : const Color(0xFFFFC629),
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
                                    child: isLoading
                                        ? const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              color: Color(0xFF111827),
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Text(
                                            loc.addButton,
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
      },
    );
  }
}
