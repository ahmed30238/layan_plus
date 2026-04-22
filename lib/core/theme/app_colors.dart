import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color _primaryBase = Color(0xFF051129);
  static const Color _secondaryBase = Color(0xFF1E294B);
  static const Color _accentBase = Color(0xFFFFD700);
  static const Color _backgroundBase = Color(0xFF051129);
  static const Color _surfaceBase = Color(0xFF0A1935);

  static const Color primary = _primaryBase;
  static const Color primaryLight = Color(0xFF081633);
  static const Color primaryDark = Color(0xFF020810);

  static const Color secondary = _secondaryBase;
  static const Color secondaryLight = Color(0xFF2A3A5C);
  static const Color secondaryDark = Color(0xFF0F1A2E);

  static const Color accent = _accentBase;
  static const Color accentLight = Color(0xFFFFC600);
  static const Color accentDark = Color(0xFFCA8A04);

  static const Color background = _backgroundBase;
  static const Color backgroundLight = Color(0xFF0B1638);
  static const Color backgroundDark = Color(0xFF020810);

  static const Color surface = _surfaceBase;
  static const Color surfaceLight = Color(0xFF0F2547);
  static const Color surfaceDark = Color(0xFF050D1E);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB8C5D6);
  static const Color textMuted = Color(0xFF6B7A8F);
  static const Color textAccent = Color(0xFFFFC600);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textLight = Color(0xFFE5E7EB);

  static const Color blue100 = Color(0xFF90CAF9);
  static const Color blue200 = Color(0xFF64B5F6);
  static const Color blue400 = Color(0xFF4FC3F7);
  static const Color blue500 = Color(0xFF2196F3);

  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFF34D399);
  static const Color successBg = Color(0xFFA7F3D0);
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFF87171);
  static const Color errorBg = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFBBF24);
  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFF60A5FA);
  static const Color infoBg = Color(0xFFDBE1FF);

  static const Color glassBackground = Color(0x0DFFFFFF);
  static const Color glassBorder = Color(0x1AFFFFFF);
  static const Color glassBorderLight = Color(0x0DFFFFFF);

  static const Color newBadge = Color(0xFF10B981);
  static const Color demoBadge = Color(0xFF3B82F6);
  static const Color trendingBadge = Color(0xFFFFC600);
  static const Color paidBadge = Color(0xFF8B5CF6);

  static const Color transparent = Colors.transparent;
  static const Color white = Colors.white;
  static const Color black = Colors.black;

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

  static Color lighten(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  static Color adjustSaturation(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withSaturation((hsl.saturation + amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color getContrastColor(Color color) {
    double luminance = color.computeLuminance();
    return luminance < 0.5 ? Colors.white : Colors.black;
  }

  static Color get onPrimary => getContrastColor(primary);
  static Color get onSecondary => getContrastColor(secondary);
  static Color get onAccent => getContrastColor(accent);
  static Color get onBackground => getContrastColor(background);
  static Color get onSurface => getContrastColor(surface);

  static Color get borderPrimary => lighten(primary, 0.35);
  static Color get outline => lighten(primary, 0.35);

  static Color get inputFill => onPrimary.withValues(alpha: 0.04);

  static Color get surfaceVariant => lighten(background, 0.02);
  static Color get surfaceContainerHighest => lighten(background, 0.02);
  static Color get outlineVariant => lighten(primary, 0.35);

  static Color get muted => adjustSaturation(darken(secondary, 0.05), -0.1);
  static Color get onSurfaceSecondary =>
      adjustSaturation(darken(secondary, 0.05), -0.1);
  static Color get onSurfaceVariant =>
      adjustSaturation(darken(secondary, 0.05), -0.1);

  static Color get tertiary => adjustSaturation(accent, 0.2);
  static Color get onTertiary => getContrastColor(tertiary);

  static Color get gradient => primary;
  static Color get surface2 => Colors.white;

  static Color get storyBackground => const Color(0xFF6B3A2A);
  static Color get storyCream => const Color(0xFFFFF8E7);
  static Color get storyCreamLight => const Color(0xFFFFF0D4);
  static Color get storyGold => const Color(0xFFFFD700);
  static Color get storyOrange => const Color(0xFFFF9800);
  static Color get storyOrangeLight => const Color(0xFFFFB74D);
  static Color get storyBrown => const Color(0xFFB5895A);
  static Color get storyBeige => const Color(0xFFFFE8C0);

  static Color get divider => const Color(0xFF334155);
  static Color get shimmer => const Color(0xFF1E293B);
  static Color get overlay => const Color(0xFF0F172A);
  static Color get shadowOverlay => Colors.black.withValues(alpha: 0.37);
  static Color get modalBarrier => Colors.black.withValues(alpha: 0.7);

  static Color get successPale => const Color(0xFFA7F3D0);
  static Color get mutedGrey => const Color(0xFF6B7280);
  static Color get textGrey => const Color(0xFF9CA3AF);
  static Color get darkGrey => const Color(0xFF111827);
  static Color get darkBlueGrey => const Color(0xFF1F2937);
  static Color get cyan => const Color(0xFF06B6D4);
  static Color get purple => const Color(0xFF9333EA);
  static Color get purpleLight => const Color(0xFFA78BFA);

  static Color get primaryBlue => const Color(0xFF2563EB);
  static Color get primaryBlueLight => const Color(0xFF60A5FA);
  static Color get lightBlueBg => const Color(0xFFBFDBFE);

  static Color get lightGrey => const Color(0xFFE5E7EB);
  static Color get grey300 => const Color(0xFFD1D5DB);
  static Color get grey400 => const Color(0xFF9CA3AF);
  static Color get grey500 => const Color(0xFF6B7280);
  static Color get grey600 => const Color(0xFF4B5563);
  static Color get slateGrey => const Color(0xFF475569);
  static Color get lightBlueGrey => const Color(0xFFCBD5E1);

  static Color get lightPurple => const Color(0xFFE9D5FF);
  static Color get purpleMedium => const Color(0xFFA78BFA);
  static Color get lightGreen => const Color(0xFFBBF7D0);
  static Color get greenMedium => const Color(0xFF34D399);
  static Color get orangeBrown => const Color(0xFF78350F);
  static Color get lightYellow => const Color(0xFFFEF3C7);
  static Color get amberOrange => const Color(0xFFD97706);
  static Color get goldYellow => const Color(0xFFFFD60A);
  static Color get goldYellowDark => const Color(0xFFFFC629);
  static Color get redWarning => const Color(0xFFF87171);
  static Color get redAlert => const Color(0xFFFF4D4F);

  static Color get bluePrimary => const Color(0xFF1A56DB);
  static Color get blueLight => const Color(0xFF60A5FA);
  static Color get blueLightBg => const Color(0xFF93C5FD);
  static Color get deepBlue => const Color(0xFF1E3A8A);
  static Color get darkNavy => const Color(0xFF0B1120);
}
