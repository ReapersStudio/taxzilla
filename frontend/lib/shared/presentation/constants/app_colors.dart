import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xFF85C041);
  static const Color secondaryColor = Color(0xFF753C8D);

  /// Light theme colors
  static const Color lightBackgroundColor = Color(0xFFFCFFFB);
  static const Color lightSurfaceColor = Color(0xFFFAFAFC);

  /// Dark theme colors
  static const Color darkBackgroundColor = Color(0xFF0F1217);
  static const Color darkSurfaceColor = Color(0xFF1D1F25);

  /// Common colors
  static const Color errorColor = Colors.red;

  /// Status colors
  static const Color pendingColor = Color(0xFFFFD600);
  static const Color overdueColor = Color(0xFFFF6A00);
  static const Color confirmedColor = Color(0xFF38C606);
  static const Color closedColor = Color(0xFFABABAB);

  /// Light theme material
  static const int _primaryColor = 0xFF85C041;
  static const int _primaryDarkColor = 0xFF85C041;

  static const int _secondaryColor = 0xFF753C8D;
  static const int _secondaryDarkColor = 0xFF753C8D;

  /// light theme other colors
  static const Color lightContraryColor = Colors.black;
  static const Color lightFillColor = Color(0xFFEFEFEF);
  static const Color lightHeaderColor = Color(0xFFF5F7F9);
  static const Color lightShadowColor = Color(0x66bcbcbc);

  /// dark theme other colors
  static const Color darkContraryColor = Colors.white;
  static const Color darkFillColor = Color(0xFF2E2E2E);
  static const Color darkHeaderColor = Color(0xFF131B1D);
  static const Color darkShadowColor = Color(0xFF191a1f);

  /// Light theme material color
  static const MaterialColor taxzillaPrimaryColor = MaterialColor(
    _primaryColor,
    <int, Color>{
      50: Color(0xFFf0f8e8),
      100: Color(0xFFdaecc6),
      200: Color(0xFFc2dfa1),
      300: Color(0xFFaad37b),
      400: Color(0xFF97c95e),
      500: Color(0xFF85c041),
      600: Color(0xFF76b039),
      700: Color(0xFF629c2f),
      800: Color(0xFF4e8826),
      900: Color(0xFF2b6715),
    },
  );

  static const MaterialColor taxzillaSecondaryColor = MaterialColor(
    _secondaryColor,
    <int, Color>{
      50: Color(0xFFf1e7f3),
      100: Color(0xFFddc3e2),
      200: Color(0xFFc89dcf),
      300: Color(0xFFb278bb),
      400: Color(0xFFa15dac),
      500: Color(0xFF92489e),
      600: Color(0xFF854397),
      700: Color(0xFF753c8d),
      800: Color(0xFF663783),
      900: Color(0xFF4c2d6f),
    },
  );

  /// Dark theme material color
  static const taxzillaPrimaryDarkColor = MaterialColor(
    _primaryDarkColor,
    <int, Color>{
      50: Color(0xFFf0f8e8),
      100: Color(0xFFdaecc6),
      200: Color(0xFFc2dfa1),
      300: Color(0xFFaad37b),
      400: Color(0xFF97c95e),
      500: Color(0xFF85c041),
      600: Color(0xFF76b039),
      700: Color(0xFF629c2f),
      800: Color(0xFF4e8826),
      900: Color(0xFF2b6715),
    },
  );

  static const MaterialColor taxzillaSecondaryDarkColor = MaterialColor(
    _secondaryDarkColor,
    <int, Color>{
      50: Color(0xFFf1e7f3),
      100: Color(0xFFddc3e2),
      200: Color(0xFFc89dcf),
      300: Color(0xFFb278bb),
      400: Color(0xFFa15dac),
      500: Color(0xFF92489e),
      600: Color(0xFF854397),
      700: Color(0xFF753c8d),
      800: Color(0xFF663783),
      900: Color(0xFF4c2d6f),
    },
  );
}
