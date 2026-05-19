import 'package:flutter/material.dart';

class AppTheme {
  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F1115),

    colorScheme: ColorScheme.dark(
      primary: Colors.blueAccent,
      secondary: Colors.blueAccent,
    ),

    cardTheme: CardThemeData(
      color: const Color(0xFF1A1D24),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    sliderTheme: const SliderThemeData(
      thumbShape: RoundSliderThumbShape(
        enabledThumbRadius: 8,
      ),
    ),
  );
}