import 'package:flutter/material.dart';

class CoffeColors {
  static const Color primary = Color(0xFFC67C4E);
  static const Color secondary = Color(0xFFEDD6C8);
  static const Color dark = Color(0xFF313131);
  static const Color grey = Color(0xFFE3E3E3);
  static const Color background = Color(0xFFF9F2ED);
}

class CoffeeTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: CoffeColors.primary,
    scaffoldBackgroundColor: const Color.fromARGB(255, 43, 19, 3),

    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: CoffeColors.primary,
      onPrimary: Colors.white,
      secondary: CoffeColors.secondary,
      onSecondary: Colors.black,
      surface: Colors.white,
      onSurface: CoffeColors.dark,
      error: Colors.red,
      onError: Colors.white,
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: CoffeColors.dark),
      bodyMedium: TextStyle(color: CoffeColors.dark),
    ),
  );
}
