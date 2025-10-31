import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan, brightness: Brightness.light),
      appBarTheme: AppBarTheme(centerTitle: true, elevation: 0, backgroundColor: Colors.cyan.shade400, foregroundColor: Colors.white),
      scaffoldBackgroundColor: Colors.cyan.shade50,
      cardTheme: CardThemeData(elevation: 4, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  static LinearGradient get primaryGradient {
    return LinearGradient(colors: [Colors.cyan.shade300, Colors.cyan.shade600], begin: Alignment.topLeft, end: Alignment.bottomRight);
  }

  static BoxDecoration get gradientBackground {
    return BoxDecoration(gradient: primaryGradient);
  }
}
