// lib/core/utils/spacing.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Spacing {
  // Horizontal Spacing
  static Widget horizontalXS() => SizedBox(width: 4.w);
  static Widget horizontalS() => SizedBox(width: 8.w);
  static Widget horizontalM() => SizedBox(width: 16.w);
  static Widget horizontalL() => SizedBox(width: 24.w);
  static Widget horizontalXL() => SizedBox(width: 32.w);

  // Vertical Spacing
  static Widget verticalXS() => SizedBox(height: 4.h);
  static Widget verticalS() => SizedBox(height: 8.h);
  static Widget verticalM() => SizedBox(height: 16.h);
  static Widget verticalL() => SizedBox(height: 24.h);
  static Widget verticalXL() => SizedBox(height: 32.h);

  // Custom Spacing
  static Widget horizontal(double value) => SizedBox(width: value.w);
  static Widget vertical(double value) => SizedBox(height: value.h);

  // Padding
  static EdgeInsets paddingAll(double value) => EdgeInsets.all(value.w);

  static EdgeInsets paddingSymmetric({
    double horizontal = 0,
    double vertical = 0,
  }) => EdgeInsets.symmetric(
    horizontal: horizontal.w,
    vertical: vertical.h,
  );

  static EdgeInsets paddingOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => EdgeInsets.only(
    left: left.w,
    top: top.h,
    right: right.w,
    bottom: bottom.h,
  );
}