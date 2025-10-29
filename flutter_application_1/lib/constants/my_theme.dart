import 'package:flutter/material.dart';

class MyTheme {
  // Seed color (coffee-inspired brown)
  static const Color seedColor = Color(0xFF6F4E37); // Coffee brown

  // Common border radius
  static const BorderRadius borderRadius = BorderRadius.all(Radius.circular(8));

  // Common button style
  static ButtonStyle roundedButtonStyle = ButtonStyle(
    shape: WidgetStateProperty.all(
      const RoundedRectangleBorder(borderRadius: borderRadius),
    ),
  );

  // Light ColorScheme (warm tones)
  static final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.light,
  ).copyWith(
    surface: const Color(0xFFF5F0EB), // Creamy background
    primary: seedColor,
    secondary: const Color(0xFFD7B89C), // Latte accent
  );

  // Light Theme (only)
  static final ThemeData theme = ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    textTheme: Typography.material2021().black.apply(
      bodyColor: const Color(0xFF3E2723), // Dark coffee text
      displayColor: const Color(0xFF3E2723),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.primary,
      foregroundColor: Colors.white,
      elevation: 6,
      titleTextStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: Colors.white,
      ),
    ),

    // floatingActionButtonTheme: FloatingActionButtonThemeData(
    //   backgroundColor: colorScheme.secondary,
    //   foregroundColor: Colors.white,
    //   elevation: 6,
    // ),

    elevatedButtonTheme: ElevatedButtonThemeData(style: roundedButtonStyle),
    filledButtonTheme: FilledButtonThemeData(style: roundedButtonStyle),
    textButtonTheme: TextButtonThemeData(style: roundedButtonStyle),
    outlinedButtonTheme: OutlinedButtonThemeData(style: roundedButtonStyle),

    listTileTheme: ListTileThemeData(
      shape: const RoundedRectangleBorder(borderRadius: borderRadius),
      tileColor: colorScheme.surface,
      selectedColor: colorScheme.primary,
      iconColor: colorScheme.primary,
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(
        fontStyle: FontStyle.italic,
        color: colorScheme.primary,
      ),
      filled: true,
      fillColor: Colors.white,
      border: const OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(width: .5, color: Colors.brown),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
      ),
    ),

    expansionTileTheme: const ExpansionTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      collapsedShape: RoundedRectangleBorder(borderRadius: borderRadius),
    ),

    cardTheme: const CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
    ),

    scaffoldBackgroundColor: Colors.brown[50],
  );
}
