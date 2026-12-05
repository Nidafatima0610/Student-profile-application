import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:student_profile_application/utils/app_spacing.dart';

/// Design palette: Midnight Navy, Warm Ivory, Champagne Gold, Subtle Teal.
abstract final class AppColors {
  // Primary dark surfaces
  static const Color midnightNavy = Color(0xFF0F172A);
  static const Color deepSlate = Color(0xFF16213A);
  static const Color charcoalInk = Color(0xFF1E293B);

  // Warm light surfaces
  static const Color warmIvory = Color(0xFFFAF8F4);
  static const Color softAlabaster = Color(0xFFF3EFE7);
  static const Color pureCard = Color(0xFFFFFFFF);

  // Accents
  static const Color champagne = Color(0xFFC9A461);
  static const Color champagneLight = Color(0xFFE8D8B8);
  static const Color champagneMuted = Color(0xFFF6EFE0);
  static const Color subtleTeal = Color(0xFF1F7A73);
  static const Color tealSoft = Color(0xFFE6F3F1);

  // Neutrals & borders
  static const Color textPrimary = Color(0xFF141B29);
  static const Color textSecondary = Color(0xFF4B5565);
  static const Color textMuted = Color(0xFF5B6474);
  static const Color textOnDark = Color(0xFFF8F5EE);
  static const Color textOnDarkMuted = Color(0xFFB8C1D1);
  static const Color hairlineBorder = Color(0xFFE6E0D4);
  static const Color darkHairlineBorder = Color(0xFF283552);
}

/// Typography pairing: Playfair Display for editorial headings,
/// Plus Jakarta Sans for clean UI & body readability.
abstract final class AppTypography {
  static const String displayFamily = 'PlayfairDisplay';
  static const String bodyFamily = 'PlusJakartaSans';

  static TextStyle display({
    double fontSize = 28,
    double weight = 700,
    Color color = AppColors.textPrimary,
    double height = 1.2,
    double letterSpacing = -0.4,
  }) {
    return TextStyle(
      fontFamily: displayFamily,
      fontSize: fontSize,
      fontWeight: _toFontWeight(weight),
      fontVariations: <FontVariation>[FontVariation.weight(weight)],
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle body({
    double fontSize = 15,
    double weight = 400,
    Color color = AppColors.textPrimary,
    double height = 1.5,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: bodyFamily,
      fontSize: fontSize,
      fontWeight: _toFontWeight(weight),
      fontVariations: <FontVariation>[FontVariation.weight(weight)],
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static FontWeight _toFontWeight(double weight) {
    if (weight >= 700) return FontWeight.w700;
    if (weight >= 600) return FontWeight.w600;
    if (weight >= 500) return FontWeight.w500;
    return FontWeight.w400;
  }
}

/// Application-wide Material 3 theme configuration.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    const ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.midnightNavy,
      onPrimary: AppColors.textOnDark,
      primaryContainer: AppColors.deepSlate,
      onPrimaryContainer: AppColors.textOnDark,
      secondary: AppColors.subtleTeal,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.tealSoft,
      onSecondaryContainer: AppColors.subtleTeal,
      tertiary: AppColors.champagne,
      onTertiary: AppColors.midnightNavy,
      tertiaryContainer: AppColors.champagneMuted,
      onTertiaryContainer: AppColors.midnightNavy,
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: AppColors.warmIvory,
      onSurface: AppColors.textPrimary,
      surfaceContainerHighest: AppColors.softAlabaster,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.hairlineBorder,
      outlineVariant: AppColors.hairlineBorder,
      shadow: Color(0x140F172A),
    );

    final TextTheme textTheme = TextTheme(
      displaySmall: AppTypography.display(fontSize: 30, weight: 700),
      headlineMedium: AppTypography.display(fontSize: 24, weight: 700),
      headlineSmall: AppTypography.display(fontSize: 20, weight: 600),
      titleLarge: AppTypography.body(
        fontSize: 18,
        weight: 700,
        height: 1.3,
        letterSpacing: -0.2,
      ),
      titleMedium: AppTypography.body(
        fontSize: 16,
        weight: 600,
        height: 1.35,
      ),
      titleSmall: AppTypography.body(
        fontSize: 14,
        weight: 600,
        height: 1.35,
      ),
      bodyLarge: AppTypography.body(
        fontSize: 15,
        weight: 400,
        color: AppColors.textPrimary,
        height: 1.55,
      ),
      bodyMedium: AppTypography.body(
        fontSize: 14,
        weight: 400,
        color: AppColors.textSecondary,
        height: 1.5,
      ),
      bodySmall: AppTypography.body(
        fontSize: 12,
        weight: 500,
        color: AppColors.textMuted,
        height: 1.4,
      ),
      labelLarge: AppTypography.body(
        fontSize: 14,
        weight: 600,
        letterSpacing: 0.2,
      ),
      labelMedium: AppTypography.body(
        fontSize: 12,
        weight: 600,
        letterSpacing: 0.4,
      ),
      labelSmall: AppTypography.body(
        fontSize: 11,
        weight: 600,
        letterSpacing: 0.8,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmIvory,
      fontFamily: AppTypography.bodyFamily,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.warmIvory,
        foregroundColor: AppColors.midnightNavy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: AppTypography.body(
          fontSize: 17,
          weight: 700,
          color: AppColors.midnightNavy,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.pureCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: const BorderSide(color: AppColors.hairlineBorder),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.champagne,
          foregroundColor: AppColors.midnightNavy,
          elevation: 0,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: AppTypography.body(
            fontSize: 14,
            weight: 700,
            color: AppColors.midnightNavy,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.midnightNavy,
          side: const BorderSide(color: AppColors.hairlineBorder, width: 1.2),
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 13,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: AppTypography.body(
            fontSize: 14,
            weight: 600,
            color: AppColors.midnightNavy,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.hairlineBorder,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
