import 'package:flutter/material.dart';

class KasminiTheme {
  // warna dominan hijau abu sesuai mockup
  static const Color green = Color(0xFF6F8C73);
  static const Color greenDark = Color(0xFF4D6B55);
  static const Color bg = Color(0xFFE9E9E9);
  static const Color card = Color(0xFFF7F7F7);
  static const Color text = Color(0xFF1F3E2C);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: green,
        primary: green,
        surface: card,
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.w800),
      ).apply(bodyColor: text, displayColor: text),
    );
  }
}
