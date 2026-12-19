import 'package:flutter/material.dart';

/// Satark design tokens — Apple-minimalist Swiss editorial palette.
/// Matches the Satark keynote pitch deck with surgical semantic accents.
class SatarkTokens {
  const SatarkTokens._();

  // Light studio surfaces
  static const Color lightBg = Color(0xFFF5F5F7);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFEEEFF3);
  static const Color lightBorder = Color(0xFFE2E4E9);
  static const Color lightInk = Color(0xFF111216);
  static const Color lightMuted = Color(0xFF6E6E73);

  // Dark titanium surfaces
  static const Color darkBg = Color(0xFF111216);
  static const Color darkSurface = Color(0xFF1C1E24);
  static const Color darkSurfaceAlt = Color(0xFF252830);
  static const Color darkBorder = Color(0xFF2E313A);
  static const Color darkInk = Color(0xFFF5F5F7);
  static const Color darkMuted = Color(0xFF989BA6);

  // Surgical single-purpose accents
  static const Color coral = Color(0xFFD92D20);
  static const Color coralSoftLight = Color(0xFFFDEDEC);
  static const Color coralSoftDark = Color(0xFF3A1A18);

  static const Color emerald = Color(0xFF0E9F6E);
  static const Color emeraldSoftLight = Color(0xFFE8F7F1);
  static const Color emeraldSoftDark = Color(0xFF123228);

  static const Color cobalt = Color(0xFF1D4ED8);
  static const Color cobaltSoftLight = Color(0xFFEAF0FD);
  static const Color cobaltSoftDark = Color(0xFF192647);

  static const Color amber = Color(0xFFB45309);
  static const Color amberSoftLight = Color(0xFFFEF3C7);
  static const Color amberSoftDark = Color(0xFF3B2810);

  // Spacing scale
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s48 = 48;

  // Radii
  static const double rSm = 10;
  static const double rMd = 14;
  static const double rLg = 18;
  static const double rPill = 999;

  // Motion
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 280);
}
