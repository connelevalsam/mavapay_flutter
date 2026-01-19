/*
* Created by Connel Asikong on 16/01/2026
*
*/

import 'package:flutter/material.dart';

class MavapayTheme {
  static const Color primaryGreen = Color(0xFF00FFAA);
  static const Color primaryPurple = Color(0xFF5426C2);
  static const Color backgroundBlack = Color(0xFF023B20);
  static const Color surfaceWhite = Colors.white;
  static const Color errorRed = Color(0xFFE53935);

  static ThemeData get theme => ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryGreen,
    scaffoldBackgroundColor: backgroundBlack,
    colorScheme: const ColorScheme.dark(
      primary: primaryGreen,
      secondary: primaryPurple,
      surfaceTint: backgroundBlack,
      surface: backgroundBlack,
      error: errorRed,
      onPrimary: Colors.black,
      onSecondary: Colors.white,
      onSurface: Colors.white,
      onError: Colors.white,
    ),
    fontFamily: 'Inter',
  );
}
