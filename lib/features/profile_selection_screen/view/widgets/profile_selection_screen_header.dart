import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/component/back_button.dart';
import '../../../../core/extensions/num.dart';
import '../../../../core/images/images.dart';

class ProfileSelectionScreenHeader extends StatelessWidget {
  const ProfileSelectionScreenHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomBackButton(),
        24.ph,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Image.asset(MyImages.logo(), width: 80.w, height: 30.h)],
        ),
        SizedBox(height: 16.h),
        Text(
          'من يتعلم اليوم؟',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 8.h),
        Text(
          'اختر الملف الشخصي للمتابعة',
          style: TextStyle(
            color: const Color(0xFFD1D5DB),
            fontSize: 15.sp,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}


