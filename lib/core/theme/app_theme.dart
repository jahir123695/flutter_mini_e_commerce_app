import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: const Color(0xFFF8F9FB),
  primaryColor: const Color(0xFFFF7A00),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFFF7A00),
    primary: const Color(0xFFFF7A00),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    elevation: 0,
    iconTheme: IconThemeData(color: Color(0xFF1E1E1E)),
    titleTextStyle: TextStyle(
      color: Color(0xFF1E1E1E),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
);
