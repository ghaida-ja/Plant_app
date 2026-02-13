import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class ThemeManager {
  static ThemeData getAppTheme() {
    return ThemeData(
      useMaterial3: true,
      primaryColor: ColorsManager.primary,
      scaffoldBackgroundColor: ColorsManager.background,

      // Color Scheme
      colorScheme: ColorScheme.fromSeed(
        seedColor: ColorsManager.primary,
        primary: ColorsManager.primary,
        secondary: ColorsManager.secondary,
        surface: ColorsManager.surface,
        error: ColorsManager.error,
        background: ColorsManager.background,
      ),

      // Text Theme
      textTheme: GoogleFonts.outfitTextTheme().apply(
        bodyColor: ColorsManager.textPrimary,
        displayColor: ColorsManager.textPrimary,
      ),

      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: ColorsManager.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: ColorsManager.textPrimary,
          size: 24,
        ),
        titleTextStyle: GoogleFonts.outfit(
          color: ColorsManager.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: ColorsManager.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: ColorsManager.primary.withOpacity(0.05),
            width: 1,
          ),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorsManager.surface,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 22,
          horizontal: 24,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(
            color: ColorsManager.primary.withOpacity(0.08),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: ColorsManager.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: ColorsManager.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: ColorsManager.error, width: 2),
        ),
        hintStyle: GoogleFonts.outfit(
          color: ColorsManager.textHint,
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
        prefixIconColor: ColorsManager.primary,
        floatingLabelStyle: GoogleFonts.outfit(
          color: ColorsManager.primary,
          fontWeight: FontWeight.w600,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsManager.primary,
          foregroundColor: ColorsManager.white,
          elevation: 8,
          shadowColor: ColorsManager.primary.withOpacity(0.4),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 32),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ColorsManager.primary,
        foregroundColor: ColorsManager.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      // SnackBar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ColorsManager.textPrimary,
        contentTextStyle: GoogleFonts.outfit(
          color: ColorsManager.white,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
