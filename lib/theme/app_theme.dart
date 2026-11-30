import 'package:flutter/material.dart';

class AppTheme {
  static const emerald = Color(0xFF075B4A);
  static const gold = Color(0xFFC7A45A);
  static const ivory = Color(0xFFFAF8F1);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: emerald, primary: emerald, secondary: gold, surface: ivory),
        scaffoldBackgroundColor: ivory,
        appBarTheme: const AppBarTheme(backgroundColor: ivory, foregroundColor: emerald, centerTitle: true),
        cardTheme: CardTheme(color: Colors.white, elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        fontFamily: 'sans-serif',
      );
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: emerald, brightness: Brightness.dark, secondary: gold),
        appBarTheme: const AppBarTheme(centerTitle: true),
        cardTheme: CardTheme(elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      );
}
