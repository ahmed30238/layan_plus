import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MainTextStyle {
  static TextStyle _mainAppTextStyle() => GoogleFonts.tajawal();

  static TextStyle boldTextStyle({
    required double fontSize,
    Color color = Colors.white,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
  }) =>
      _mainAppTextStyle().copyWith(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: FontWeight.w700,
        letterSpacing: letterSpacing?.sp,
        height: height,
        decoration: decoration,
      );

  static TextStyle mediumTextStyle({
    required double fontSize,
    Color color = Colors.white,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
  }) =>
      _mainAppTextStyle().copyWith(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: FontWeight.w500,
        letterSpacing: letterSpacing?.sp,
        height: height,
        decoration: decoration,
      );

  static TextStyle regularTextStyle({
    required double fontSize,
    Color color = Colors.white,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
  }) =>
      _mainAppTextStyle().copyWith(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: FontWeight.normal,
        letterSpacing: letterSpacing?.sp,
        height: height,
        decoration: decoration,
      );

  static TextStyle lightTextStyle({
    required double fontSize,
    Color color = Colors.white,
    double? letterSpacing,
    double? height,
    TextDecoration? decoration,
  }) =>
      _mainAppTextStyle().copyWith(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: FontWeight.w300,
        letterSpacing: letterSpacing?.sp,
        height: height,
        decoration: decoration,
      );
}
