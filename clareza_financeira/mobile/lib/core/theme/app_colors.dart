import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette
  static const Color primary = Color(0xFFB3122D); // Deep red
  static const Color secondary = Color(0xFFE53935); // Bright red
  static const Color accent = Color(0xFFFF6B6B); // Soft coral
  static const Color wine = Color(0xFF6E0F1D);
  
  // Neutral Palette
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGrey = Color(0xFFFFF6F7);
  static const Color mediumGrey = Color(0xFFF1D9DC);
  static const Color darkGrey = Color(0xFF7A6B6E);
  static const Color black = Color(0xFF22191B);

  // Accent & Status Colors
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFDC3545);

  // Background Colors
  static const Color backgroundLight = Color(0xFFFFFBFC);
  static const Color backgroundDark = Color(0xFF1A0A10);

  // Card Colors
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF2A1017);

  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF6E0F1D),
      Color(0xFFB3122D),
      Color(0xFFE53935),
    ],
  );

  static const LinearGradient premiumSoftGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFF5F6),
      Color(0xFFFFE9EC),
      Color(0xFFFFFFFF),
    ],
  );
}
