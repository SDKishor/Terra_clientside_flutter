import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TerraTheme {
  // Light Mode Colors
  static const Color forestGreen = Color(0xFF2D4F1E);
  static const Color terracotta = Color(0xFFE6A15C);
  static const Color eggshell = Color(0xFFEFF5EB);
  static const Color nearBlack = Color(0xFF1C1B1F);

  // Dark Mode Colors (Midnight Forest Palette)
  static const Color midnightGreen = Color(0xFF121B10); // Deep background
  static const Color deepSurface = Color(0xFF1E261C);  // For cards/elevated items
  static const Color mutedTerracotta = Color(0xFFD48F4B); // Softer accent for dark mode

  // Base Text Themes
  static final TextTheme _lightTextTheme = GoogleFonts.outfitTextTheme(ThemeData.light().textTheme);
  static final TextTheme _darkTextTheme = GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme);

  // LIGHT THEME
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: forestGreen,
        secondary: terracotta,
        surface: eggshell,
        onSurface: nearBlack,
      ),
      scaffoldBackgroundColor: eggshell,
      textTheme: _buildTextTheme(_lightTextTheme, forestGreen, nearBlack),
      appBarTheme: _buildAppBarTheme(eggshell, forestGreen),
      elevatedButtonTheme: _buildButtonTheme(forestGreen),
    );
  }

  // DARK THEME
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: forestGreen,
        secondary: mutedTerracotta,
        surface: midnightGreen,
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: midnightGreen,
      // Pass white/light grey for dark mode text
      textTheme: _buildTextTheme(_darkTextTheme, Colors.white, Colors.white70,),
      appBarTheme: _buildAppBarTheme(midnightGreen, Colors.white),
      elevatedButtonTheme: _buildButtonTheme(forestGreen),

      // Additional Dark Mode specificity
      cardTheme: CardThemeData(
        color: deepSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  // Helper to build TextTheme to avoid repetition
  static TextTheme _buildTextTheme(TextTheme base, Color displayColor, Color bodyColor) {
    return base.copyWith(
      displayLarge: GoogleFonts.fraunces(
        textStyle: base.displayLarge,
        fontWeight: FontWeight.bold,
        color: displayColor,
      ),
      displayMedium: GoogleFonts.fraunces(
        textStyle: base.displayMedium,
        fontWeight: FontWeight.w600,
        color: displayColor,
      ),
      titleLarge: GoogleFonts.fraunces(
        textStyle: base.titleLarge,
        fontWeight: FontWeight.w600,
        color: displayColor,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        color: bodyColor,
        fontSize: 16,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        color: bodyColor.withValues(alpha: 0.8),
      ),
    );
  }

  // Helper for AppBarTheme
  static AppBarTheme _buildAppBarTheme(Color bgColor, Color textColor) {
    return AppBarTheme(
      backgroundColor: bgColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: textColor),
      titleTextStyle: GoogleFonts.fraunces(
        color: textColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Helper for ButtonTheme
  static ElevatedButtonThemeData _buildButtonTheme(Color color) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    );
  }
}