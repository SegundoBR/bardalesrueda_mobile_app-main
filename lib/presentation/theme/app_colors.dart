import 'package:flutter/material.dart';

/// Global theme mode state
class AppThemeColors {
  static bool _isDarkMode = false;

  static void setThemeMode(bool isDark) {
    _isDarkMode = isDark;
  }

  static bool get isDarkMode => _isDarkMode;
}

class AppColors {
  static bool get _isDark => AppThemeColors.isDarkMode;

  /// HEX to Color
  static Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  // Brand
  static const Color primary = Color(0xFF2563EB);
  static const Color primary2 = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primaryLight = Color(0xFFDBEAFE);
  static const Color successBrand = Color(0xFF16A34A);
  static const Color actionRed = Color(0xFFB94E50);
  static const Color actionRedStrong = Color(0xFFB43C48);
  static const Color accentBlue = Color(0xFF1E8CFF);
  static const Color accentColor = primary2;

  // Neutral scale
  static Color get secondary =>
      _isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

  static Color get secondaryDark =>
      _isDark ? const Color(0xFF64748B) : const Color(0xFF475569);

  static Color get secondaryLight =>
      _isDark ? const Color(0xFFCBD5E1) : const Color(0xFFCBD5E1);

  // Main backgrounds
  static Color get background =>
      _isDark ? const Color(0xFF020617) : const Color(0xFFF8FAFC);

  static Color get surface => _isDark ? const Color(0xFF0F172A) : Colors.white;

  static Color get card => _isDark ? const Color(0xFF111827) : Colors.white;

  static Color get backgroundSecondary =>
      _isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);

  // Text
  static Color get textPrimary =>
      _isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);

  static Color get textSecondary =>
      _isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569);

  static Color get textTertiary =>
      _isDark ? const Color(0xFF94A3B8) : const Color(0xFF94A3B8);

  static Color get textDisabled =>
      _isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1);

  // Status
  static Color get success =>
      _isDark ? const Color(0xFF22C55E) : const Color(0xFF16A34A);

  static Color get error =>
      _isDark ? const Color(0xFFEF4444) : const Color(0xFFDC2626);

  static Color get warning =>
      _isDark ? const Color(0xFFF59E0B) : const Color(0xFFD97706);

  static Color get info =>
      _isDark ? const Color(0xFF60A5FA) : const Color(0xFF3B82F6);

  // Actions
  static Color get favorite =>
      _isDark ? const Color(0xFFF43F5E) : const Color(0xFFE11D48);

  static Color get purchase => success;

  static Color get discount =>
      _isDark ? const Color(0xFFFBBF24) : const Color(0xFFF59E0B);

  // Borders
  static Color get borderSubtle =>
      _isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0);

  static Color get borderProminent =>
      _isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1);

  // Basic aliases
  static Color get white => Colors.white;
  static Color get black => Colors.black;

  static Color get card2 => card;

  static Color get greyLight =>
      _isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0);

  static Color get greyMedium =>
      _isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1);

  static Color get greyDark =>
      _isDark ? const Color(0xFF475569) : const Color(0xFF64748B);

  // Overlays
  static Color get overlayDark => const Color(0x66000000);
  static Color get overlayMedium => const Color(0x44000000);
  static Color get overlayLight => const Color(0x22000000);

  // Special
  static Color get shimmer =>
      _isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);

  static Color get placeholder =>
      _isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);

  // Onboarding palette
  static const Color onboardingStart = Color(0xFF0D2D5A);
  static const Color onboardingMid = Color(0xFF081F3E);
  static const Color onboardingEnd = Color(0xFF030F22);
  static const Color onboardingGlowA = Color(0xFF61AFFF);
  static const Color onboardingGlowB = Color(0xFF3A71E8);
  static const Color onboardingDotBg = Color(0xFFF3EFF5);
  static const Color onboardingDotActive = Color(0xFFFF4D4D);

  // Diagnostic palette
  static const Color diagnosticBgStart = Color(0xFFF8F4F3);
  static const Color diagnosticBgMid = Color(0xFFF1F1F4);
  static const Color diagnosticBgEnd = Color(0xFFE9E8ED);
  static const Color diagnosticSurface = Color(0xFFF8F8FA);
  static const Color diagnosticSurfaceSoft = Color(0xFFF1F1F4);
  static const Color diagnosticBorder = Color(0xFFE1E1E6);
  static const Color diagnosticTitle = Color(0xFF2A2930);
  static const Color diagnosticBody = Color(0xFF6F7076);
  static const Color diagnosticEmphasis = Color(0xFF26242B);

  // Compatibility aliases
  static Color get errorColor => error;
  static Color get successColor => success;
  static Color get warningColor => warning;
  static Color get infoColor => info;
  static Color get textHint => textTertiary;
  static Color get borderColor => borderProminent;

  static Color get grisBorder => borderProminent;
  static Color get backgroundColor => background;
  static Color get surfaceColor => surface;
  static Color get cardColor => card;

  // Helpers
  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  static Color lighten(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color darken(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  static LinearGradient gradient({
    required Color start,
    required Color end,
    AlignmentGeometry beginAlignment = Alignment.topLeft,
    AlignmentGeometry endAlignment = Alignment.bottomRight,
  }) {
    return LinearGradient(
      begin: beginAlignment,
      end: endAlignment,
      colors: [start, end],
    );
  }

  static LinearGradient get primaryGradient =>
      gradient(start: primary, end: primaryDark);

  static LinearGradient get neutralGradient =>
      gradient(start: surface, end: card);

  static List<Color> get categoryColors => [
    primary,
    success,
    warning,
    favorite,
    accentColor,
  ];

  static Color getCategoryColor(int index) {
    return categoryColors[index % categoryColors.length];
  }
}
