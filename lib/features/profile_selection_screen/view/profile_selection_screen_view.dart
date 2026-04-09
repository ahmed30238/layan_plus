import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/profile_selection_screen/view/widgets/parent_card.dart';
import 'package:layan_plus/features/profile_selection_screen/view/widgets/profile_selection_screen_header.dart';
import 'package:layan_plus/features/profile_selection_screen/view/widgets/student_card.dart';

import '../../../core/extensions/num.dart';
import '../../../core/utils/responsive_helper.dart';

class ProfileSelectionScreen extends StatelessWidget {
  const ProfileSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);
    
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF051636), Color(0xFF0a2553), Color(0xFF051636)],
              stops: [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Blurred background circles
              Positioned(
                top: -0.1.sh,
                left: -0.1.sw,
                child: Container(
                  width: 384.w,
                  height: 384.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue.shade600.withValues(alpha: 0.2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade600.withValues(alpha: 0.2),
                        blurRadius: 100.r,
                        spreadRadius: 50.r,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: -0.1.sh,
                right: -0.1.sw,
                child: Container(
                  width: 384.w,
                  height: 384.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFFC107).withValues(alpha: 0.1),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFC107).withValues(alpha: 0.1),
                        blurRadius: 100.r,
                        spreadRadius: 50.r,
                      ),
                    ],
                  ),
                ),
              ),

              // Main content
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 24.h,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 448.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Header
                            ProfileSelectionScreenHeader(),
                            32.ph,

                            SizedBox(
                              width: 250.w,
                              child: const StudentCard(),
                            ),
                            24.ph,

                            // Parent Profile Card
                            SizedBox(
                              width: 250.w,
                              child: const ParentCard(),
                            ),
                            32.ph,
                          ],
                        ),
                      ),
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
}
