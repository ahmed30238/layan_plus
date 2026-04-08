import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF051129);
  static const Color primaryLight = Color(0xFF081633);
  static const Color primaryDark = Color(0xFF020810);

  static const Color accent = Color(0xFFFFD700);
  static const Color accentLight = Color(0xFFFFC600);
  static const Color accentWithOpacity = Color(0xFFFFD700);

  static const Color surface = Color(0xFF1E294B);
  static const Color surfaceLight = Color(0xFF2A3A5C);
  static const Color surfaceDark = Color(0xFF0F1A2E);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB8C5D6);
  static const Color textMuted = Color(0xFF6B7A8F);
  static const Color textAccent = Color(0xFFFFC600);

  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  static const Color glassBackground = Color(0x0DFFFFFF);
  static const Color glassBorder = Color(0x1AFFFFFF);
  static const Color glassBorderLight = Color(0x0DFFFFFF);

  static const Color newBadge = Color(0xFF10B981);
  static const Color demoBadge = Color(0xFF3B82F6);
  static const Color trendingBadge = Color(0xFFFFC600);
  static const Color paidBadge = Color(0xFF8B5CF6);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, primaryLight, primary],
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, Colors.white],
  );

  static RadialGradient purpleGlow = RadialGradient(
    colors: [Colors.purple.withValues(alpha: 0.2), Colors.transparent],
  );

  static RadialGradient blueGlow = RadialGradient(
    colors: [Colors.blue.withValues(alpha: 0.15), Colors.transparent],
  );
}