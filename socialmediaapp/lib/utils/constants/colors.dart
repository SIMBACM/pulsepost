import 'package:flutter/material.dart';

class CColors {
  CColors._();

  // APP BASIC COLORS
  static const Color primary = Color(0xFF4b68ff);
  static const Color secondary = Color(0xFFFFE24B);
  static const Color accent = Color(0xFFfb0c7f);

  // TEXT COLORS
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  // BACKGROUND COLORS
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBackground = Color(0xFFFFF3FF);

  // BCKGROUND CONTAINER COLORS
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = CColors.light.withOpacity(0.05);

  // BUTTON COLORS
  static const Color buttonPrimary = Colors.blue;
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // BORDER COLORS
  static const Color borderprimary = Color(0xFFD9D9D9);
  static const Color bordersecondary = Color(0xFFE6E6E6);

  // ERROR VALIDATION COLORS
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF1976D2);

  // NUETRAL SHADES
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

  // GRADIENT COLORS
  static const Gradient linerGradient = LinearGradient(
    begin: Alignment(0.0, 0.0),
    end: Alignment(0.707, -0.707),
    colors: [Color(0xffff9a9e), Color(0xFFFAD0C4), Color(0xFFFAD0C4)],
  );
}
