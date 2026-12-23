import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_fonts.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';

class AppTheme {
  /// Light Theme Data
  static ThemeData lightTheme = ThemeData(
    cardTheme: const CardThemeData(
      color: AppColors.lightSurfaceColor,
      elevation: 12,
      shadowColor: AppColors.lightShadowColor,
    ),
    chipTheme: ChipThemeData(
      labelStyle: const TextStyle(color: AppColors.darkFillColor),
      secondaryLabelStyle: const TextStyle(
        color: AppColors.lightFillColor,
        fontWeight: FontWeight.bold,
      ),
      selectedColor: AppColors.primaryColor,
      showCheckmark: false,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(AppSizes.cardBorderRadius.toDouble()),
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.light,
      primary: AppColors.primaryColor,
      onPrimary: AppColors.darkContraryColor,
      secondary: AppColors.secondaryColor,
      seedColor: AppColors.primaryColor,
      surface: AppColors.lightSurfaceColor,
    ),
    dropdownMenuTheme: const DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          AppColors.lightSurfaceColor,
        ),
      ),
    ),
    extensions: <ThemeExtension<dynamic>>[
      AppThemeColors(
        contraryColor: AppColors.lightContraryColor,
        otpPinFillColor: AppColors.lightFillColor,
      ),
    ],
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: AppSizes.borderRadius.circularBorderRadius,
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
    fontFamily: AppFonts.inter,
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: AppColors.errorColor,
        ),
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      fillColor: AppColors.lightFillColor,
      filled: true,
      floatingLabelStyle: const TextStyle(
        color: Colors.black,
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: AppSizes.borderRadius.circularBorderRadius,
        ),
        textStyle: const TextStyle(
          fontSize: 14,
        ),
      ),
    ),
    scaffoldBackgroundColor: AppColors.lightBackgroundColor,
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (state) {
            return state.contains(WidgetState.selected)
                ? AppColors.primaryColor
                : null;
          },
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (state) {
            return state.contains(WidgetState.selected) ? Colors.white : null;
          },
        ),
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 48,
      ),
      displayMedium: TextStyle(
        fontSize: 40,
      ),
      displaySmall: TextStyle(
        fontSize: 32,
      ),
      headlineLarge: TextStyle(
        fontSize: 28,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        fontSize: 12,
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.normal,
      ),
    ),
  );

  /// Dark Theme Data
  static ThemeData darkTheme = ThemeData(
    cardTheme: const CardThemeData(
      color: AppColors.darkSurfaceColor,
      elevation: 8,
      shadowColor: AppColors.darkShadowColor,
    ),
    chipTheme: ChipThemeData(
      labelStyle: const TextStyle(color: AppColors.lightFillColor),
      secondaryLabelStyle: const TextStyle(
        color: AppColors.darkFillColor,
        fontWeight: FontWeight.bold,
      ),
      selectedColor: AppColors.primaryColor,
      showCheckmark: false,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(AppSizes.cardBorderRadius.toDouble()),
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      primary: AppColors.primaryColor,
      onPrimary: AppColors.lightContraryColor,
      secondary: AppColors.taxzillaSecondaryColor,
      seedColor: AppColors.taxzillaPrimaryColor,
      surface: AppColors.darkSurfaceColor,
    ),
    dropdownMenuTheme: const DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          AppColors.darkSurfaceColor,
        ),
      ),
    ),
    extensions: <ThemeExtension<dynamic>>[
      AppThemeColors(
        contraryColor: AppColors.darkContraryColor,
        otpPinFillColor: AppColors.darkFillColor,
      ),
    ],
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: AppSizes.buttonBorderRadius.circularBorderRadius,
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ),
    fontFamily: AppFonts.inter,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkFillColor,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: AppColors.errorColor,
        ),
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      floatingLabelStyle: const TextStyle(
        color: Colors.white,
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: AppSizes.borderRadius.circularBorderRadius,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: AppSizes.buttonBorderRadius.circularBorderRadius,
        ),
        textStyle: const TextStyle(
          fontSize: 14,
        ),
      ),
    ),
    scaffoldBackgroundColor: AppColors.darkBackgroundColor,
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (state) {
            return state.contains(WidgetState.selected)
                ? AppColors.primaryColor
                : null;
          },
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (state) {
            return state.contains(WidgetState.selected) ? Colors.black : null;
          },
        ),
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 48,
      ),
      displayMedium: TextStyle(
        fontSize: 40,
      ),
      displaySmall: TextStyle(
        fontSize: 32,
      ),
      headlineLarge: TextStyle(
        fontSize: 28,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
      ),
      titleLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      titleMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        fontSize: 12,
      ),
      bodySmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.normal,
      ),
    ),
  );
}
