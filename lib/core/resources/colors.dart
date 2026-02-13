import 'package:flutter/material.dart';

abstract class ColorsManager {
  // Nature-Inspired Palette
  static const Color primary = Color(0xFF2D6A4F); // Forest Green
  static const Color secondary = Color(0xFF52B788); // Sage Green
  static const Color accent = Color(0xFFB7E4C7); // Light Mint
  static const Color Earth = Color(0xFF74C69D); // Earthy Green

  static const Color background = Color(0xFFF8F9F8); // Very light sage tint
  static const Color surface = Color(0xFFFFFFFF); // White

  static const Color textPrimary = Color(0xFF1B4332); // Dark Green-Gray
  static const Color textSecondary = Color(0xFF40916C); // Leaf Green
  static const Color textHint = Color(0xFF95D5B2); // Soft Green-Gray

  static const Color error = Color(0xFFD90429); // Modern Red
  static const Color success = Color(0xFF2D6A4F); // Matching primary green
  static const Color warning = Color(0xFFFFB703); // Warm Amber

  // Soft Gradients
  static const List<Color> mainGradient = [
    Color(0xFF1B4332),
    Color(0xFF2D6A4F),
  ];

  static const List<Color> softGradient = [
    Color(0xFF2D6A4F),
    Color(0xFF52B788),
  ];

  // Common Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;
  static const Color shadow = Color(0x1A000000); // Soft Shadow

  // Neon/Glow Variants
  static const Color neonGreen = Color(0xFF00FF87);
  static const Color glowPrimary = Color(0x332D6A4F);

  // Backwards compatibility
  static const Color button = primary;
  static const Color headerText = primary;
  static const Color grey = textSecondary;
}
