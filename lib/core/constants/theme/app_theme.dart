import 'package:flutter/material.dart';
import 'app_button_styles.dart';
import 'custom_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    fontFamily: 'Cairo',

    // ── Color scheme ────────────────────────────────────────────────────
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryColor,
      onPrimary: AppColors.onPrimaryColor,
      secondary: AppColors.secondaryColor,
      onSecondary: AppColors.onSecondaryColor,
      error: AppColors.errorColor,
      onError: AppColors.onErrorColor,
      surface: AppColors.surfaceColor,
      onSurface: AppColors.onSurfaceColor,
    ),

    scaffoldBackgroundColor: AppColors.backgroundColor,

    // ── AppBar ──────────────────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primaryColor,
      foregroundColor: AppColors.onPrimaryColor,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.onPrimaryColor,
      ),
      iconTheme: IconThemeData(color: AppColors.onPrimaryColor),
    ),

    // ── Elevated button ─────────────────────────────────────────────────
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.onPrimaryColor,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: AppButtonStyles.roundedShape(),
        textStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),

    // ── Text button ─────────────────────────────────────────────────────
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        shape: AppButtonStyles.roundedShape(),
        textStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),

    // ── Outlined button ─────────────────────────────────────────────────
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        side: const BorderSide(color: AppColors.primaryColor),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: AppButtonStyles.roundedShape(),
        textStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: AppButtonStyles.roundedShape(),
        textStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ── Input decoration ────────────────────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.babyblue,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.cardBorderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.cardBorderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
      ),
      labelStyle: const TextStyle(
        fontFamily: 'Cairo',
        color: AppColors.mutedTextColor,
      ),
      hintStyle: const TextStyle(
        fontFamily: 'Cairo',
        color: AppColors.mutedTextColor,
      ),
    ),

    // ── Card ────────────────────────────────────────────────────────────
    cardTheme: CardThemeData(
      color: AppColors.surfaceColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.cardBorderColor),
      ),
      margin: EdgeInsets.zero,
    ),

    // ── Divider ─────────────────────────────────────────────────────────
    dividerTheme: const DividerThemeData(
      color: AppColors.dividerColor,
      thickness: 1,
      space: 0,
    ),

    // ── Chip ────────────────────────────────────────────────────────────
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.babyblue,
      labelStyle: const TextStyle(
        fontFamily: 'Cairo',
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w600,
      ),
      side: const BorderSide(color: AppColors.primaryColor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    // ── Bottom navigation bar ───────────────────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.surfaceColor,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.mutedTextColor,
      elevation: 8,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 11,
        fontWeight: FontWeight.w400,
      ),
    ),

    // ── Progress indicator / refresh ────────────────────────────────────
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryColor,
    ),

    // ── Snack bar ───────────────────────────────────────────────────────
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.primaryColor,
      contentTextStyle: const TextStyle(
        fontFamily: 'Cairo',
        color: AppColors.onPrimaryColor,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),

    // ── Text ────────────────────────────────────────────────────────────
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceColor,
      ),
      displayMedium: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceColor,
      ),
      displaySmall: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceColor,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceColor,
      ),
      titleLarge: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceColor,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceColor,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceColor,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w400,
        color: AppColors.mutedTextColor,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceColor,
      ),
      labelMedium: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w500,
        color: AppColors.mutedTextColor,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w400,
        color: AppColors.mutedTextColor,
      ),
    ),
  );
}
