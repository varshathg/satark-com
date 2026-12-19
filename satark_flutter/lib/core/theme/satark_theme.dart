import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'satark_tokens.dart';

/// Builds consistent light and dark [ThemeData] for Satark.
class SatarkTheme {
  const SatarkTheme._();

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final bg = isDark ? SatarkTokens.darkBg : SatarkTokens.lightBg;
    final surface = isDark
        ? SatarkTokens.darkSurface
        : SatarkTokens.lightSurface;
    final border = isDark ? SatarkTokens.darkBorder : SatarkTokens.lightBorder;
    final ink = isDark ? SatarkTokens.darkInk : SatarkTokens.lightInk;
    final muted = isDark ? SatarkTokens.darkMuted : SatarkTokens.lightMuted;

    final baseText = isDark
        ? Typography.material2021().white
        : Typography.material2021().black;
    final textTheme = GoogleFonts.interTextTheme(baseText).copyWith(
      displaySmall: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.9,
        color: ink,
        height: 1.12,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: ink,
        height: 1.2,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        color: ink,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: ink,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: ink,
        height: 1.45,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12.5,
        fontWeight: FontWeight.w400,
        color: muted,
        height: 1.4,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
        color: muted,
      ),
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: isDark ? SatarkTokens.emerald : SatarkTokens.lightInk,
      onPrimary: isDark ? SatarkTokens.darkBg : Colors.white,
      secondary: SatarkTokens.cobalt,
      onSecondary: Colors.white,
      error: SatarkTokens.coral,
      onError: Colors.white,
      surface: surface,
      onSurface: ink,
      outline: border,
      surfaceContainerHighest: isDark
          ? SatarkTokens.darkSurfaceAlt
          : SatarkTokens.lightSurfaceAlt,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      textTheme: textTheme,
      dividerColor: border,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SatarkTokens.rLg),
          side: BorderSide(color: border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(color: muted, fontSize: 14),
        contentPadding: const EdgeInsets.all(SatarkTokens.s16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SatarkTokens.rMd),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SatarkTokens.rMd),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SatarkTokens.rMd),
          borderSide: BorderSide(
            color: isDark ? SatarkTokens.emerald : SatarkTokens.cobalt,
            width: 1.5,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: SatarkTokens.s20,
            vertical: SatarkTokens.s12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SatarkTokens.rMd),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          side: BorderSide(color: border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SatarkTokens.rMd),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        elevation: 0,
        indicatorColor: isDark
            ? SatarkTokens.emeraldSoftDark
            : SatarkTokens.lightSurfaceAlt,
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.inter(fontSize: 11.5, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
