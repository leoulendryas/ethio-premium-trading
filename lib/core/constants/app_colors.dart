import 'package:flutter/material.dart';

/// App color palette matching the Ethio Premium Trading brand identity:
/// Premium bold aesthetic with sharp architectural contrast: Black, Red, White.
class AppColors {
  AppColors._();

  // Dark Mode Palette (Primary Brand Persona)
  static const Color darkBackground = Color(0xFF0A0A0A);
  static const Color darkSurface = Color(0xFF161616);
  static const Color darkCard = Color(0xFF1C1C1C);
  static const Color darkBorder = Color(0xFF262626);
  static const Color darkBorderLight = Color(0xFF383838);

  // Light Mode Palette
  static const Color lightBackground = Color(0xFFF6F6F6);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E2E2);
  static const Color lightTextPrimary = Color(0xFF111111);
  static const Color lightTextSecondary = Color(0xFF555555);

  // Brand Red Accent
  static const Color redPrimary = Color(0xFFD7263D);
  static const Color redHover = Color(0xFFB81D31);
  static const Color redDark = Color(0xFF8B1221);
  static const Color redGlow = Color(0x33D7263D);
  static const Color redSubtle = Color(0x1AD7263D);

  // Neutral Accents
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color pureBlack = Color(0xFF000000);
  static const Color textMutedDark = Color(0xFF9E9E9E);
  static const Color textDimDark = Color(0xFF6E6E6E);

  // Functional Accents
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
  static const Color starGold = Color(0xFFFBBF24);

  // Chapa & Ethiopian FinTech Accents
  static const Color chapaGreen = Color(0xFF00C06D);
  static const Color telebirrBlue = Color(0xFF005DAA);
  static const Color cbeBirrPurple = Color(0xFF672379);
}
