import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: const Color(0xFFC4C4C4),

  elevatedButtonTheme:  ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF799CF0),
      textStyle: const TextStyle(
        color: Color(0xFFEEEEEE),
      ),
    ),
  ),
);