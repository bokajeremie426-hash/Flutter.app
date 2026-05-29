import 'package:flutter/material.dart';

class AppTheme {
  // ── Core Brand Colors ──────────────────────────────────────
  static const Color primaryColor   = Color(0xFFE85D33);
  static const Color gold           = Color(0xFFD4A017);
  static const Color goldLight      = Color(0xFFFFD700);

  // ── Nouveaux fonds clairs ──────────────────────────────────
  static const Color lightBg        = Color(0xFFFEF9F0);
  static const Color surfaceLight   = Color(0xFFFFFFFF);
  static const Color surfaceMedium  = Color(0xFFF5F0E6);
  static const Color surfaceAccent  = Color(0xFFFCE4C3);

  // ── Card Accent Colors ─────────────────────────────────────
  static const Color cardBlue       = Color(0xFF0D47A1);
  static const Color cardOrange     = Color(0xFFBF360C);
  static const Color cardGreen      = Color(0xFF1B5E20);
  static const Color cardPurple     = Color(0xFF4A148C);
  static const Color cardRed        = Color(0xFFB71C1C);

  // ── Textes ─────────────────────────────────────────────────
  static const Color textPrimary    = Color(0xFF2C1A0C);
  static const Color textSecondary  = Color(0xFF6B4E2E);
  static const Color textMuted      = Color(0xFFA18F74);

  // ── Semantic ───────────────────────────────────────────────
  static const Color success        = Color(0xFF2E7D32);
  static const Color successLight   = Color(0xFF4CAF50);
  static const Color danger         = Color(0xFFC62828);

  // ── Aliases ────────────────────────────────────────────────
  static const Color backgroundColor    = lightBg;
  static const Color surfaceDark        = surfaceLight;
  static const Color textPrimaryColor   = textPrimary;
  static const Color textSecondaryColor = textSecondary;
  static const Color secondaryColor     = gold;

  // ── Decorations ────────────────────────────────────────────
  static BoxDecoration cardDecoration({Color? border}) => BoxDecoration(
    color: surfaceLight,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: (border ?? gold).withOpacity(0.3), width: 1.2),
    boxShadow: [
      BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4)),
    ],
  );

  static LinearGradient get goldGradient => const LinearGradient(
    colors: [goldLight, Color(0xFFC8860A)],
  );

  static LinearGradient get bgGradient => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFF9F0), Color(0xFFFDF5E6), Color(0xFFF5EDE0)],
    stops: [0.0, 0.5, 1.0],
  );

  // ── Theme Data ─────────────────────────────────────────────
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: lightBg,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
        surface: surfaceLight,
        primary: primaryColor,
        secondary: gold,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w800,
          letterSpacing: 1,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceLight,
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: gold.withOpacity(0.4)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: gold.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: gold, width: 1.5),
        ),
        labelStyle: TextStyle(color: textSecondary),
        hintStyle: TextStyle(color: textMuted),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.w900, fontSize: 32),
        headlineMedium: TextStyle(color: gold, fontWeight: FontWeight.w900, fontSize: 24),
        titleLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.bold, fontSize: 18),
        titleMedium: TextStyle(color: textPrimary, fontWeight: FontWeight.w600, fontSize: 16),
        bodyLarge: TextStyle(color: textSecondary, fontSize: 15, height: 1.5),
        bodyMedium: TextStyle(color: textSecondary, fontSize: 13),
        labelSmall: TextStyle(color: textMuted, fontSize: 11, letterSpacing: 0.5),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceLight,
        selectedItemColor: gold,
        unselectedItemColor: textMuted,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.5),
        unselectedLabelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.w600),
        elevation: 8,
      ),
      dividerColor: Colors.black12,
      iconTheme: const IconThemeData(color: textSecondary),
    );
  }
}