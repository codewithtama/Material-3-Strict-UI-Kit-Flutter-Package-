import 'package:flutter/material.dart';

/// Preset color palettes for the Material 3 Strict UI Kit.
/// These color schemes are carefully curated for modern, premium aesthetics,
/// avoiding harsh primary colors and prioritizing readability and contrast.
abstract class StrictColorScheme {
  /// A modern, deep slate light color scheme.
  static ColorScheme get light {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF1B3D54),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFD6ECFF),
      onPrimaryContainer: Color(0xFF001D31),
      secondary: Color(0xFF535F6B),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFD7E3F1),
      onSecondaryContainer: Color(0xFF101C2B),
      tertiary: Color(0xFF6B5778),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFF3DAFF),
      onTertiaryContainer: Color(0xFF251431),
      error: Color(0xFFBA1A1A),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      surface: Color(0xFFF8F9FA),
      onSurface: Color(0xFF1A1C1E),
      surfaceContainerHighest: Color(0xFFE1E2E5),
      onSurfaceVariant: Color(0xFF43474E),
      outline: Color(0xFF73777F),
      outlineVariant: Color(0xFFC3C7CF),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF2F3033),
      onInverseSurface: Color(0xFFF1F0F4),
      inversePrimary: Color(0xFFADC9E6),
      surfaceTint: Color(0xFF1B3D54),
    );
  }

  /// A modern, deep slate dark color scheme.
  static ColorScheme get dark {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFADC9E6),
      onPrimary: Color(0xFF00334E),
      primaryContainer: Color(0xFF004B6F),
      onPrimaryContainer: Color(0xFFD6ECFF),
      secondary: Color(0xFFBBC7DB),
      onSecondary: Color(0xFF25313D),
      secondaryContainer: Color(0xFF3B4855),
      onSecondaryContainer: Color(0xFFD7E3F1),
      tertiary: Color(0xFFD7BDE6),
      onTertiary: Color(0xFF3B2948),
      tertiaryContainer: Color(0xFF523F5F),
      onTertiaryContainer: Color(0xFFF3DAFF),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      surface: Color(0xFF111315),
      onSurface: Color(0xFFE2E2E6),
      surfaceContainerHighest: Color(0xFF43474E),
      onSurfaceVariant: Color(0xFFC3C7CF),
      outline: Color(0xFF8D9199),
      outlineVariant: Color(0xFF43474E),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE2E2E6),
      onInverseSurface: Color(0xFF2F3033),
      inversePrimary: Color(0xFF1B3D54),
      surfaceTint: Color(0xFFADC9E6),
    );
  }

  /// Generates a cohesive custom ColorScheme based on a seed color.
  static ColorScheme generate(Color seedColor, {required Brightness brightness}) {
    return ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    ).copyWith(
      // Material 3 specification specifies surfaceTint equal to primary color by default
      surfaceTint: seedColor,
    );
  }
}
