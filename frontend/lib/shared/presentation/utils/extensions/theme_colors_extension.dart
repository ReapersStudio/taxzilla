import 'package:flutter/material.dart';

class AppThemeColors extends ThemeExtension<AppThemeColors> {
  /// Contrary colors for theme.
  final Color contraryColor;

  /// OTP Pin Fill Color
  final Color otpPinFillColor;

  AppThemeColors({
    required this.contraryColor,
    required this.otpPinFillColor,
  });

  @override
  ThemeExtension<AppThemeColors> copyWith({
    Color? contraryColor,
    Color? otpPinFillColor,
  }) =>
      AppThemeColors(
        contraryColor: contraryColor ?? this.contraryColor,
        otpPinFillColor: otpPinFillColor ?? this.otpPinFillColor,
      );

  @override
  ThemeExtension<AppThemeColors> lerp(
      covariant ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) {
      return this;
    }

    return AppThemeColors(
      contraryColor:
          Color.lerp(contraryColor, other.contraryColor, t) ?? contraryColor,
      otpPinFillColor: Color.lerp(otpPinFillColor, other.otpPinFillColor, t) ??
          otpPinFillColor,
    );
  }
}
