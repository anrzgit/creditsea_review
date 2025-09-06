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
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.resolveWith<Color>((
        Set<MaterialState> states,
      ) {
        if (states.contains(MaterialState.disabled)) {
          return Colors.grey.shade300; // Or any disabled color
        }
        return AppPallete.gradient2; // Your normal color
      }),
      foregroundColor: MaterialStateProperty.resolveWith<Color>((
        Set<MaterialState> states,
      ) {
        if (states.contains(MaterialState.disabled)) {
          return Colors.grey.shade400; // Disabled text color
        }
        return Colors.white; // Enabled text color
      }),
      textStyle: MaterialStateProperty.all(
        const TextStyle(fontSize: 17, fontStyle: FontStyle.normal),
      ),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      elevation: MaterialStateProperty.all(1),
      padding: MaterialStateProperty.all(
        const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
  );

  static final _chipTheme = ChipThemeData(
    backgroundColor: AppPallete.backgroundColor,
    side: BorderSide.none,
  );

  // static final darkThemeMode = ThemeData.dark().copyWith(
  //   scaffoldBackgroundColor: AppPallete.backgroundColor,
  //   inputDecorationTheme: InputDecorationTheme(
  //     filled: true,
  //     fillColor: const Color.fromRGBO(52, 51, 67, 1),
  //     border: _border,
  //     focusedBorder: _focusedBorder,
  //     hintStyle: const TextStyle(color: Colors.grey),
  //   ),
  //   elevatedButtonTheme: _elevatedButtonTheme,
  //   chipTheme: _chipTheme,
  // );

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
    elevatedButtonTheme: _elevatedButtonTheme,
  );
}
