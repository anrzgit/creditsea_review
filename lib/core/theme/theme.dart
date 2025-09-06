import 'package:credit_sea/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AppTheme {
  //
  static final _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: BorderSide.none,
  );
  static final _focusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: const BorderSide(
      color: Color.fromRGBO(187, 63, 221, 1),
      width: 2.0,
    ),
  );

  //

  static final _elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      backgroundColor: const Color.fromRGBO(187, 63, 221, 1),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );

  static final _chipTheme = ChipThemeData(
    backgroundColor: AppPallete.backgroundColor,
    side: BorderSide.none,
  );

  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color.fromRGBO(52, 51, 67, 1),
      border: _border,
      focusedBorder: _focusedBorder,
      hintStyle: const TextStyle(color: Colors.grey),
    ),
    elevatedButtonTheme: _elevatedButtonTheme,
    chipTheme: _chipTheme,
  );

  ////
  static final lightThemeMode = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.white,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color.fromRGBO(242, 242, 247, 1),
      border: _border,
      focusedBorder: _focusedBorder,
      hintStyle: const TextStyle(color: Colors.grey),
    ),
  );
}
