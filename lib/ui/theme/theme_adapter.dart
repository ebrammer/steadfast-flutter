import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/typography.dart';

/// Theme adapter.
///
/// Maps tokens directly to Flutter's ColorScheme.
/// This is the only place where tokens are mapped to Material.
/// Supports both light and dark modes.
class ThemeAdapter {
  ThemeAdapter._();

  /// Creates a ColorScheme from tokens for light mode.
  static ColorScheme createLightColorScheme() {
    return const ColorScheme.light(
      // “Dark CTA” + icon/text
      primary: ThisColor.stone800,
      onPrimary: ThisColor.stone50,

      // Prevent random Material accents (chips, toggles, etc.)
      secondary: ThisColor.stone800,
      onSecondary: ThisColor.stone50,

      // Default surfaces + text
      surface: ThisColor.white,
      onSurface: ThisColor.stone950,

      surfaceContainer: ThisColor.stone100,

      // Borders/dividers
      outline: ThisColor.stone200,

      // Errors (swap to your red tokens later)
      // If you truly want fewer: delete these and accept Material defaults for now.
      error: ThisColor.red600, // TODO: replace with red600
      onError: ThisColor.white, // TODO: replace with white
      // Shadow/scrim - Overlay effects
      // Used for: Shadows (elevation), scrims (dialogs, bottom sheets), overlays
      shadow: Colors.black,
      scrim: Colors.black,
    );
  }

  /// Creates a ColorScheme from tokens for dark mode.
  static ColorScheme _createDarkColorScheme() {
    return const ColorScheme.dark(
      // “Dark CTA” + icon/text
      primary: ThisColor.slate50,
      onPrimary: ThisColor.slate900,

      // Prevent random Material accents (chips, toggles, etc.)
      secondary: ThisColor.slate100,
      onSecondary: ThisColor.slate900,

      // Default surfaces + text
      surface: ThisColor.slate800,
      onSurface: ThisColor.slate50,

      // Borders/dividers
      outline: ThisColor.slate700,

      // Errors (swap to your red tokens later)
      // If you truly want fewer: delete these and accept Material defaults for now.
      error: ThisColor.red600, // TODO: replace with red600
      onError: ThisColor.white, // TODO: replace with white
      // Shadow/scrim - Overlay effects
      // Used for: Shadows (elevation), scrims (dialogs, bottom sheets), overlays
      shadow: Colors.black,
      scrim: Colors.black,
    );
  }

  /// Creates a ColorScheme from tokens.
  static ColorScheme createColorScheme({
    Brightness brightness = Brightness.light,
  }) {
    return brightness == Brightness.dark
        ? _createDarkColorScheme()
        : createLightColorScheme();
  }

  /// Creates a TextTheme from tokens.
  static TextTheme createTextTheme({required ColorScheme colorScheme}) {
    final Color defaultTextColor = colorScheme.onSurface;

    return TextTheme(
      displayLarge: TypographyTokens.displayLarge.copyWith(
        color: defaultTextColor,
      ),
      displayMedium: TypographyTokens.displayMedium.copyWith(
        color: defaultTextColor,
      ),
      displaySmall: TypographyTokens.displaySmall.copyWith(
        color: defaultTextColor,
      ),
      headlineLarge: TypographyTokens.headlineLarge.copyWith(
        color: defaultTextColor,
      ),
      headlineMedium: TypographyTokens.headlineMedium.copyWith(
        color: defaultTextColor,
      ),
      headlineSmall: TypographyTokens.headlineSmall.copyWith(
        color: defaultTextColor,
      ),
      titleLarge: TypographyTokens.titleLarge.copyWith(color: defaultTextColor),
      titleMedium: TypographyTokens.titleMedium.copyWith(
        color: defaultTextColor,
      ),
      titleSmall: TypographyTokens.titleSmall.copyWith(color: defaultTextColor),
      bodyLarge: TypographyTokens.bodyLarge.copyWith(color: defaultTextColor),
      bodyMedium: TypographyTokens.bodyMedium.copyWith(color: defaultTextColor),
      bodySmall: TypographyTokens.bodySmall.copyWith(color: defaultTextColor),
      labelLarge: TypographyTokens.labelLarge.copyWith(color: defaultTextColor),
      labelMedium: TypographyTokens.labelMedium.copyWith(
        color: defaultTextColor,
      ),
      labelSmall: TypographyTokens.labelSmall.copyWith(color: defaultTextColor),
    );
  }

  /// Creates a ThemeData from tokens.
  static ThemeData createTheme({Brightness brightness = Brightness.light}) {
    final colorScheme = createColorScheme(brightness: brightness);
    final textTheme = createTextTheme(colorScheme: colorScheme);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: brightness,
      fontFamily: TypographyTokens.fontFamily,
      textTheme: textTheme,
    );
  }
}
