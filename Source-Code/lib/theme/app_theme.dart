import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryOrange = Color(0xFFF47721);
  static const Color darkOrange = Color(0xFFE96313);
  static const Color softPeach = Color(0xFFFFF0E4);
  static const Color creamBg = Color(0xFFFFFCF8);
  static const Color charcoalText = Color(0xFF252525);

  static ThemeData light() => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: creamBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryOrange,
          primary: primaryOrange,
          secondary: darkOrange,
          surface: Colors.white,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: creamBg,
          foregroundColor: charcoalText,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: softPeach),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryOrange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          ),
        ),
      );

  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryOrange,
          primary: primaryOrange,
          brightness: Brightness.dark,
        ),
      );
}
