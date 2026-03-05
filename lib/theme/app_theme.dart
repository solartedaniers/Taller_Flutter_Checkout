import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF5A67F2);
  static const Color secondaryBlue = Color(0xFF6A75F9);
  static const Color backgroundGrey = Color(0xFFF4F6FA);

  static ThemeData theme() {
    return ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: backgroundGrey,
      primaryColor: primaryBlue,
    );
  }
}