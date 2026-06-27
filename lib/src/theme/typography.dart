import 'package:flutter/material.dart';

/// Material 3 Typography Scale specifications.
/// Enforces correct font weights, line heights, and letter spacings.
/// Defaults to 'Outfit' as the primary typeface for modern, premium design aesthetics,
/// which can be overridden via [fontFamily].
abstract class StrictTypography {
  /// Default font family used across the UI kit for a premium look.
  static const String defaultFontFamily = 'Outfit';

  /// Generates the Material 3 TextTheme configuration.
  static TextTheme textTheme({String fontFamily = defaultFontFamily}) {
    return TextTheme(
      displayLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 57.0,
        fontWeight: FontWeight.w400,
        height: 1.12, // 64px line height
        letterSpacing: -0.25,
      ),
      displayMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 45.0,
        fontWeight: FontWeight.w400,
        height: 1.16, // 52px line height
        letterSpacing: 0.0,
      ),
      displaySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 36.0,
        fontWeight: FontWeight.w400,
        height: 1.22, // 44px line height
        letterSpacing: 0.0,
      ),
      headlineLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 32.0,
        fontWeight: FontWeight.w400,
        height: 1.25, // 40px line height
        letterSpacing: 0.0,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 28.0,
        fontWeight: FontWeight.w400,
        height: 1.29, // 36px line height
        letterSpacing: 0.0,
      ),
      headlineSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 24.0,
        fontWeight: FontWeight.w400,
        height: 1.33, // 32px line height
        letterSpacing: 0.0,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 22.0,
        fontWeight: FontWeight.w500, // Medium for title clarity
        height: 1.27, // 28px line height
        letterSpacing: 0.0,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16.0,
        fontWeight: FontWeight.w500,
        height: 1.50, // 24px line height
        letterSpacing: 0.15,
      ),
      titleSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
        height: 1.43, // 20px line height
        letterSpacing: 0.1,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16.0,
        fontWeight: FontWeight.w400,
        height: 1.50, // 24px line height
        letterSpacing: 0.5,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14.0,
        fontWeight: FontWeight.w400,
        height: 1.43, // 20px line height
        letterSpacing: 0.25,
      ),
      bodySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12.0,
        fontWeight: FontWeight.w400,
        height: 1.33, // 16px line height
        letterSpacing: 0.4,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
        height: 1.43, // 20px line height
        letterSpacing: 0.1,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12.0,
        fontWeight: FontWeight.w500,
        height: 1.33, // 16px line height
        letterSpacing: 0.5,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 11.0,
        fontWeight: FontWeight.w500,
        height: 1.45, // 16px line height
        letterSpacing: 0.5,
      ),
    );
  }
}
