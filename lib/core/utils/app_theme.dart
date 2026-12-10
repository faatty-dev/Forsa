import 'package:flutter/material.dart';

/// [Ya_Skander_A9ra]
/// onSurface : The containers background color
/// onPrimary : Main Text color
/// primary : Dhaher howa kel blue
/// secondary: b9iyet les text => secondary text
///

abstract class AppTheme {
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: _darkColorScheme,
    fontFamily: "Inter",
  );
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: _lightColorScheme,
    fontFamily: "Inter",
  );

  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    surface: Color(0xFF032F40),
    onSurface: Color(0xFF02252F),
    primary: Color(0xFF0FC9F2),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFFAAAFD7),
    tertiary: Color(0xff40577D),
    shadow: Color(0xff94a3bb),
    onPrimaryFixed: Color(0xff333333),
  );

  static const ColorScheme _lightColorScheme = ColorScheme.light(
    surface: Color(0xFFF2F8FA),
    onSurface: Color(0xFFFFFFFF),
    primary: Color(0xFF0FC9F2),
    onPrimary: Color(0xFF333333),
    secondary: Color(0xFF9aa3b8),
    tertiary: Color(0xff8F9298),
    onPrimaryFixed: Color(0xff333333),
    shadow: Color(0xff94a3bb),
  );
}
