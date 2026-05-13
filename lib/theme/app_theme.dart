import 'package:flutter/material.dart';

class AppTheme {
  static const Color voidBlack = Color(0xFF05070B);
  static const Color deepNavy = Color(0xFF09111E);
  static const Color panelNavy = Color(0xCC111B2A);
  static const Color lineSteel = Color(0xFF253244);
  static const Color ember = Color(0xFFFFA726);
  static const Color gold = Color(0xFFFFD166);
  static const Color frost = Color(0xFFE8EEF7);
  static const Color mutedSteel = Color(0xFF96A3B8);

  static ThemeData get darkIndustrial {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: ember,
      brightness: Brightness.dark,
      surface: panelNavy,
      primary: ember,
      secondary: gold,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: voidBlack,
      colorScheme: colorScheme,
      fontFamily: 'Segoe UI',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: frost,
          fontSize: 30,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
        ),
        headlineSmall: TextStyle(
          color: frost,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
        ),
        titleMedium: TextStyle(
          color: frost,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
        ),
        bodyMedium: TextStyle(
          color: mutedSteel,
          fontSize: 14,
          letterSpacing: 0,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0x99101A28),
        labelStyle: const TextStyle(color: mutedSteel),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: lineSteel),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: lineSteel),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: ember, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ember,
          foregroundColor: const Color(0xFF171006),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: gold,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      cardTheme: CardThemeData(
        color: panelNavy,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
