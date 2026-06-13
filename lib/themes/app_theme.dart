import 'package:flutter/material.dart';

class AppTheme {
  // ── Brand Colors ──────────────────────────────────────────
  static const Color primaryRed    = Color(0xFFE60023);
  static const Color pureWhite     = Color(0xFFFFFFFF);
  static const Color lightGrey     = Color(0xFFEEEEEE);
  static const Color mediumGrey    = Color(0xFF767676);

  // ── Dark Theme Colors ─────────────────────────────────────
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface    = Color(0xFF1E1E1E);
  static const Color darkCard       = Color(0xFF2A2A2A);
  static const Color darkBorder     = Color(0xFF3A3A3A);

  // ── Light Theme ───────────────────────────────────────────
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF8F8F8),
    colorScheme: const ColorScheme.light(
      primary: primaryRed,
      surface: pureWhite,
    ),
    useMaterial3: true,
  );

  // ── Dark Theme ────────────────────────────────────────────
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: primaryRed,
      surface: darkSurface,
    ),
    useMaterial3: true,
  );
}