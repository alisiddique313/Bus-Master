import 'package:flutter/material.dart';

abstract final class GameColors {
  static const ink = Color(0xFF17233B);
  static const navy = Color(0xFF253653);
  static const sky = Color(0xFFBDEBFF);
  static const cream = Color(0xFFFFF8E9);
  static const coral = Color(0xFFFF765E);
  static const yellow = Color(0xFFFFC94A);
  static const mint = Color(0xFF66D6B0);
  static const lavender = Color(0xFFB9A7F5);
  static const muted = Color(0xFF78849A);
}

abstract final class GameTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: GameColors.coral,
      brightness: Brightness.light,
      surface: GameColors.cream,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: GameColors.cream,
      fontFamily: 'Arial',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: GameColors.ink,
          fontSize: 32,
          fontWeight: FontWeight.w900,
          letterSpacing: -1.2,
        ),
        headlineMedium: TextStyle(
          color: GameColors.ink,
          fontSize: 24,
          fontWeight: FontWeight.w800,
        ),
        titleLarge: TextStyle(
          color: GameColors.ink,
          fontSize: 19,
          fontWeight: FontWeight.w800,
        ),
        bodyMedium: TextStyle(
          color: GameColors.muted,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
