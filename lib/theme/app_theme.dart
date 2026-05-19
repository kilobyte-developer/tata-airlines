// lib/theme/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData darkTheme = ThemeData(

    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor:
        const Color(0xFF09090B),

    colorScheme: ColorScheme.dark(

      primary:
          Colors.cyanAccent,

      secondary:
          Colors.cyanAccent,

      surface:
          const Color(0xFF111113),
    ),

    appBarTheme: const AppBarTheme(

      backgroundColor:
          Colors.transparent,

      elevation: 0,

      centerTitle: true,

      titleTextStyle: TextStyle(

        fontSize: 24,

        fontWeight:
            FontWeight.w700,

        color: Colors.white,
      ),
    ),

    cardTheme: CardThemeData(

      color:
          Colors.white.withOpacity(
        0.05,
      ),

      elevation: 0,

      margin: EdgeInsets.zero,

      shape:
          RoundedRectangleBorder(

        borderRadius:
            BorderRadius.circular(
          28,
        ),
      ),
    ),

    sliderTheme: SliderThemeData(

      activeTrackColor:
          Colors.cyanAccent,

      thumbColor:
          Colors.cyanAccent,

      overlayColor:
          Colors.cyanAccent
              .withOpacity(0.2),

      inactiveTrackColor:
          Colors.white12,
    ),

    elevatedButtonTheme:
        ElevatedButtonThemeData(

      style:
          ElevatedButton.styleFrom(

        backgroundColor:
            Colors.cyanAccent,

        foregroundColor:
            Colors.black,

        elevation: 0,

        textStyle:
            const TextStyle(

          fontWeight:
              FontWeight.bold,

          fontSize: 16,
        ),

        shape:
            RoundedRectangleBorder(

          borderRadius:
              BorderRadius.circular(
            18,
          ),
        ),
      ),
    ),
  );
}