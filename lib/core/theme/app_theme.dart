import 'package:flutter/material.dart';

/// Light & dark themes for the Ejary platform (Material 3).
class AppTheme {
  static const Color _seedColor = Color(0xFF0E7C66);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: _seedColor,
        brightness: Brightness.light,
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: _seedColor,
        brightness: Brightness.dark,
      );
}
