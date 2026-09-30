import 'package:flutter/material.dart';

/// App color palette matching the Ethio Premium Trading brand identity:
/// Premium bold aesthetic with sharp architectural contrast: Black, Red, White.
class AppColors {
  AppColors._();

  // Dark Mode Palette (Primary Brand Persona)
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color darkBorder = Color(0xFF2E2E2E);
  static const Color darkBorderLight = Color(0xFF424242);

  // Light Mode Palette
  static const Color lightBackground = Color(0xFFF6F6F6);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E2E2);
  static const Color lightTextPrimary = Color(0xFF000000);
  static const Color lightTextSecondary = Color(0xFF555555);

  // Brand Red Accent (#FF1800)
  static const Color redPrimary = Color(0xFFFF1800);
  static const Color redHover = Color(0xFFD91400);
  static const Color redDark = Color(0xFF990E00);
  static const Color redGlow = Color(0x33FF1800);
  static const Color redSubtle = Color(0x1AFF1800);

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
