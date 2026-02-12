// ============================================================
// 🎨 App Theme — Design System
// ============================================================
// This file defines the entire look and feel of the app.
// Students: Study the color palette, typography, and card styles.
// ============================================================

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🎨 Color Palette
  static const Color primaryColor = Color(0xFF6C63FF);   // Modern Purple
  static const Color secondaryColor = Color(0xFF03DAC6); // Teal Accent
  static const Color darkBackground = Color(0xFF121212); // Deep Black
  static const Color surfaceColor = Color(0xFF1E1E1E);   // Card Background

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: darkBackground,

      // Typography — Using Google Fonts 'Inter'
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme,
      ).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        elevation: 0,
        centerTitle: true,
      ),

      // Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: surfaceColor,
      ),
    );
  }
}
