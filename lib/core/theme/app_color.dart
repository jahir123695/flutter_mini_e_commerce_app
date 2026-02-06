import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFFFF7A00);
  static const Color primaryLight = Color(0xFFFFF3E8);

  // Backgrounds
  static const Color scaffold = Color(0xFFF6F7F9); // Main grey bg
  static Color softGrey = Colors.grey.shade300; // Cards bg
  static const Color card = Color(0xFFFFFFFF); // Pure white (rare use)

  // Input / Fields
  static const Color inputFill = Color(0xFFF1F3F6);

  // Text
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color hint = Color(0xFFA0A0A0);

  // Border / Divider
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);

  // Status
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);
}
