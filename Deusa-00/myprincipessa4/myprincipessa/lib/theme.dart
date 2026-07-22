import 'package:flutter/material.dart';

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0E1410),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF7CFF4D),
      brightness: Brightness.dark,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF0A110D),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
      bodyMedium: TextStyle(fontSize: 14, height: 1.4),
    ),
  );
}

// Alias fixo pra usar no app.dart (evita quebrar nome no futuro)
final ThemeData appTheme = buildTheme();


