import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font.dart';

/// Typography tokens for the app.
///
/// These are raw text styles (size, weight, height) that are later mapped to
/// Material in the theme adapter. Use AppTheme typography in widgets.
class TypographyTokens {
  TypographyTokens._();

  static const String fontFamily = 'Noto Sans';

  // Font weights (100-800)
  static const FontWeight w100 = FontWeight.w100;
  static const FontWeight w200 = FontWeight.w200;
  static const FontWeight w300 = FontWeight.w300;
  static const FontWeight w400 = FontWeight.w400;
  static const FontWeight w500 = FontWeight.w500;
  static const FontWeight w600 = FontWeight.w600;
  static const FontWeight w700 = FontWeight.w700;
  static const FontWeight w800 = FontWeight.w800;

  // Display
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xl4,
    fontWeight: w700,
    height: FontSize.tight,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xl3,
    fontWeight: w700,
    height: FontSize.tight,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xl2,
    fontWeight: w600,
    height: FontSize.tight,
  );

  // Headlines
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xl2,
    fontWeight: w600,
    height: FontSize.tight,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xl,
    fontWeight: w600,
    height: FontSize.tight,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.lg,
    fontWeight: w600,
    height: FontSize.tight,
  );

  // Titles
  static const TextStyle titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xl,
    fontWeight: w600,
    height: FontSize.normal,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.lg,
    fontWeight: w600,
    height: FontSize.normal,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.md,
    fontWeight: w600,
    height: FontSize.normal,
  );

  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.md,
    fontWeight: w400,
    height: FontSize.normal,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.sm,
    fontWeight: w400,
    height: FontSize.normal,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xs,
    fontWeight: w400,
    height: FontSize.normal,
  );

  // Labels
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.sm,
    fontWeight: w600,
    height: FontSize.tight,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.sm,
    fontWeight: w400,
    height: FontSize.tight,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: FontSize.xs,
    fontWeight: w500,
    height: FontSize.tight,
  );
}
