import 'package:flutter/material.dart';

class AppTheme {
  static Color lightBg = Colors.white;
  static Color darkBg = Color(0xFF121212);

  static Color primaryTextLight = Colors.black;
  static Color primaryTextDark = Colors.white;

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBg,
    primaryColor: Colors.black,
    fontFamily: 'Roboto',

    textTheme: TextTheme(
      bodyLarge: TextStyle(color: primaryTextLight),
      bodyMedium: TextStyle(color: primaryTextLight),
      titleLarge: TextStyle(
        color: primaryTextLight,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    primaryColor: Colors.white,
    fontFamily: 'Roboto',

    textTheme: TextTheme(
      bodyLarge: TextStyle(color: primaryTextDark),
      bodyMedium: TextStyle(color: primaryTextDark),
      titleLarge: TextStyle(
        color: primaryTextDark,
        fontWeight: FontWeight.bold,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
    ),
  );
}
