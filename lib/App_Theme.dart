import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/SizeConfig.dart';

class AppTheme {
  AppTheme._();

  /* ================= LIGHT COLORS ================= */

  static final Color _lightPrimary = Colors.purple.shade800;
  static const Color _lightBackground = Colors.white;
  static const Color _lightOnPrimary = Colors.white;
  static const Color _lightOnBackground = Colors.black;
  static const Color _lightCardColor = Colors.white70;

  /* ================= DARK COLORS ================= */

  static final Color _darkPrimary = Colors.grey.shade800;
  static const Color _darkBackground = Colors.black;
  static const Color _darkOnPrimary = Colors.white;
  static const Color _darkOnBackground = Colors.white;
  static const Color _darkCardColor = Colors.grey;

  /* ================= LIGHT THEME ================= */

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.light(
      primary: _lightPrimary,
      secondary: Colors.pink.shade200,
      background: _lightBackground,
      onPrimary: _lightOnPrimary,
      onBackground: _lightOnBackground,
    ),

    scaffoldBackgroundColor: _lightBackground,

    textTheme: _lightTextTheme,

    appBarTheme: AppBarTheme(
      backgroundColor: _lightPrimary,
      foregroundColor: _lightOnPrimary,
      elevation: 4,
      titleTextStyle: _lightTextTheme.titleLarge,
      iconTheme: const IconThemeData(color: Colors.white),
    ),

    cardTheme: CardThemeData(
      elevation: 6,
      color: _lightCardColor,
      shadowColor: Colors.grey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.yellow,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        textStyle: _lightTextTheme.labelLarge,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _lightPrimary),
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );

  /* ================= DARK THEME ================= */

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.dark(
      primary: _darkPrimary,
      secondary: Colors.red,
      background: _darkBackground,
      onPrimary: _darkOnPrimary,
      onBackground: _darkOnBackground,
    ),

    scaffoldBackgroundColor: _darkBackground,

    textTheme: _darkTextTheme,

    appBarTheme: AppBarTheme(
      backgroundColor: _darkPrimary,
      foregroundColor: _darkOnPrimary,
      elevation: 4,
      titleTextStyle: _darkTextTheme.titleLarge,
      iconTheme: const IconThemeData(color: Colors.white),
    ),

    cardTheme: CardThemeData(
      elevation: 6,
      color: _darkCardColor,
      shadowColor: Colors.white70,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        textStyle: _darkTextTheme.labelLarge,
      ),
    ),
  );

  /* ================= TEXT THEMES ================= */

  static final TextTheme _lightTextTheme = TextTheme(
    displayLarge: GoogleFonts.oswald(
      fontSize: 2.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: _lightOnBackground,
    ),
    headlineLarge: GoogleFonts.oswald(
      fontSize: 2.4 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.w600,
      color: _lightOnBackground,
    ),
    titleLarge: GoogleFonts.lobster(
      fontSize: 2.2 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),
    bodyLarge: GoogleFonts.ptSans(
      fontSize: 2.1 * SizeConfig.textMultiplier,
      color: _lightOnBackground,
    ),
    bodyMedium: GoogleFonts.ptSans(
      fontSize: 1.9 * SizeConfig.textMultiplier,
      color: _lightOnBackground,
    ),
    bodySmall: GoogleFonts.ptSans(
      fontSize: 1.7 * SizeConfig.textMultiplier,
      color: _lightOnBackground,
    ),
    labelLarge: GoogleFonts.ptSans(
      fontSize: 1.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  );

  static final TextTheme _darkTextTheme = _lightTextTheme.apply(
    bodyColor: _darkOnBackground,
    displayColor: _darkOnBackground,
  );
}