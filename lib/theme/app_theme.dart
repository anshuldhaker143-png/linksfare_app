import 'package:flutter/material.dart';

class LinksfareTheme {
  static const Color bgDark = Color(0xFF060E0B);
  static const Color surfaceDark = Color(0xFF0B1712);
  static const Color surfaceElevated = Color(0xFF10221A);
  static const Color emeraldAccent = Color(0xFF10B981);
  static const Color mintSoft = Color(0xFF6EE7B7);
  static const Color borderSubtle = Color(0xFF1B3328);

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark,
      colorScheme: const ColorScheme.dark(
        primary: emeraldAccent,
        secondary: mintSoft,
        surface: surfaceDark,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontFamily: 'Georgia',
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
          color: Colors.white,
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          height: 1.4,
          color: Color(0xFFCBD5E1),
        ),
      ),
    );
  }
}
