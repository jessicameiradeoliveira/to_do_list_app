import 'package:flutter/material.dart';

class AppTheme {
  static const Color coffeeBrown = Color(0xFF6F4E37);
  static const Color coffeeLight = Color(0xFFA67B5B);
  static const Color beige = Color(0xFFE8D5B7);
  static const Color offWhite = Color(0xFFF5F0EB);
  static const Color warmWhite = Color(0xFFFDF8F3);
  static const Color darkBrown = Color(0xFF3E2723);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: coffeeBrown,
    scaffoldBackgroundColor: offWhite,
    colorScheme: const ColorScheme.light(
      primary: coffeeBrown,
      secondary: coffeeLight,
      surface: warmWhite,
      background: offWhite,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: coffeeBrown,
      foregroundColor: warmWhite,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: warmWhite,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: warmWhite,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: coffeeLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: coffeeLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: coffeeBrown, width: 2),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: coffeeBrown,
        foregroundColor: warmWhite,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: coffeeBrown,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: beige,
      selectedColor: coffeeBrown,
      labelStyle: const TextStyle(color: coffeeBrown),
      secondaryLabelStyle: const TextStyle(color: warmWhite),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: coffeeLight,
    scaffoldBackgroundColor: const Color(0xFF1A120E),
    colorScheme: const ColorScheme.dark(
      primary: coffeeLight,
      secondary: beige,
      surface: Color(0xFF2C1F1A),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2C1F1A),
      foregroundColor: beige,
      elevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF2C1F1A),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF2C1F1A),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: coffeeLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: coffeeLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: beige, width: 2),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: coffeeLight,
        foregroundColor: const Color(0xFF1A120E),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: beige,
      ),
    ),
  );
}