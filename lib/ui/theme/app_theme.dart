import 'package:flutter/material.dart';

/// App theme abstraction layer.
///
/// Provides semantic color names that read from Material ColorScheme.
/// This decouples widgets from Material, allowing easy theme system swaps.
/// Widgets should use AppTheme.of(context) instead of Theme.of(context).colorScheme.
class AppTheme {
  const AppTheme._(this._colorScheme, this._textTheme);

  final ColorScheme _colorScheme;
  final TextTheme _textTheme;

  /// Get AppTheme from BuildContext
  static AppTheme of(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AppTheme._(theme.colorScheme, theme.textTheme);
  }

  /// Color properties
  AppThemeColors get color => AppThemeColors(_colorScheme);

  /// Typography properties
  AppThemeTypography get text => AppThemeTypography(_textTheme, _colorScheme);

  /// Brightness (light/dark mode)
  Brightness get brightness => _colorScheme.brightness;

  /// Check if dark mode
  bool get isDark => _colorScheme.brightness == Brightness.dark;
}

/// Semantic typography properties.
///
/// Widgets should use these instead of Material's TextTheme directly.
class AppThemeTypography {
  const AppThemeTypography(this._textTheme, this._colorScheme);

  final TextTheme _textTheme;
  final ColorScheme _colorScheme;

  // ============================================================================
  // Primary Content
  // ============================================================================

  /// Large headline (e.g., screen titles).
  TextStyle get titlePrimary => _textTheme.titleLarge ?? const TextStyle();

  /// Body copy.
  TextStyle get bodyPrimary => _textTheme.bodyLarge ?? const TextStyle();

  /// Secondary body copy.
  TextStyle get bodySecondary => (_textTheme.bodyMedium ?? const TextStyle())
      .copyWith(color: _colorScheme.onSurface);

  /// Small meta text (timestamps, labels).
  TextStyle get meta => (_textTheme.labelMedium ?? const TextStyle()).copyWith(
    color: _colorScheme.onSurface,
  );

  /// Button and action labels.
  TextStyle get action => _textTheme.labelLarge ?? const TextStyle();
}

/// Semantic color properties.
///
/// All colors read from Material ColorScheme but provide semantic naming.
class AppThemeColors {
  const AppThemeColors(this._colorScheme);

  final ColorScheme _colorScheme;

  // ============================================================================
  // Button Colors
  // ============================================================================

  /// Primary button background (default state)
  Color get buttonPrimary => _colorScheme.primary;

  /// Primary button text
  Color get buttonPrimaryText => _colorScheme.onPrimary;

  /// Primary button background (disabled state)
  /// Uses primary color with reduced opacity for less prominent appearance.
  Color get buttonPrimaryDisabled =>
      _colorScheme.primary.withValues(alpha: 0.4);

  /// Primary button text (disabled state)
  /// Uses onSurface with reduced opacity for less prominent appearance.
  Color get buttonPrimaryTextDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Secondary button background (gray scale)
  Color get buttonSecondary => _colorScheme.surfaceContainer;

  /// Secondary button text
  Color get buttonSecondaryText => _colorScheme.onSurface;

  /// Secondary button background (disabled state)
  /// Uses surface container with reduced opacity for less prominent appearance.
  Color get buttonSecondaryDisabled =>
      _colorScheme.surfaceContainer.withValues(alpha: 0.4);

  /// Secondary button text (disabled state)
  /// Uses onSurface with reduced opacity for less prominent appearance.
  Color get buttonSecondaryTextDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Secondary button icon
  Color get buttonSecondaryIcon => _colorScheme.onSurface;

  /// Secondary button icon (disabled)
  /// Note: ButtonIcon applies alpha directly to original color, this is for reference only.
  Color get buttonSecondaryIconDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Tertiary button background (transparent)
  Color get buttonTertiary => Colors.transparent;

  /// Tertiary button text (default)
  Color get buttonTertiaryText => _colorScheme.onSurface.withValues(alpha: 0.7);

  /// Tertiary button text (selected state)
  Color get buttonTertiaryTextActive => _colorScheme.onSurface;

  /// Tertiary button text (disabled)
  /// Uses onSurface with reduced opacity for less prominent appearance.
  Color get buttonTertiaryTextDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Tertiary button icon (default)
  Color get buttonTertiaryIcon => _colorScheme.onSurface.withValues(alpha: 0.7);

  /// Tertiary button icon (active state)
  Color get buttonTertiaryIconActive => _colorScheme.primary;

  /// Tertiary button icon (disabled)
  /// Note: ButtonIcon applies alpha directly to original color, this is for reference only.
  Color get buttonTertiaryIconDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Outline button background (transparent)
  Color get buttonOutline => Colors.transparent;

  /// Outline button text
  Color get buttonOutlineText => _colorScheme.onSurface;

  /// Outline button text (disabled)
  /// Uses onSurface with reduced opacity for less prominent appearance.
  Color get buttonOutlineTextDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Outline button icon
  Color get buttonOutlineIcon => _colorScheme.onSurface;

  /// Outline button icon (disabled)
  /// Note: ButtonIcon applies alpha directly to original color, this is for reference only.
  Color get buttonOutlineIconDisabled =>
      _colorScheme.onSurface.withValues(alpha: 0.30);

  /// Outline button border
  Color get buttonOutlineBorder => _colorScheme.outline;

  /// Selected button background (for tertiary and icon buttons when selected)
  Color get buttonSelectedBackground => _colorScheme.primary;

  /// Selected button foreground (text/icon color when selected)
  Color get buttonSelectedForeground => _colorScheme.onPrimary;

  // ============================================================================
  // Background Colors
  // ============================================================================

  /// Main background
  Color get background => _colorScheme.surface;

  /// Secondary background (elevated surfaces)
  Color get backgroundSecondary => _colorScheme.surfaceContainer;

  /// Tertiary background
  Color get backgroundTertiary => _colorScheme.surfaceContainerLow;

  // ============================================================================
  // Text Colors
  // ============================================================================

  /// Primary text color
  Color get textPrimary => _colorScheme.onSurface;

  /// Secondary text color
  Color get textSecondary => _colorScheme.onSurface.withValues(alpha: 0.7);

  /// Tertiary text color
  Color get textTertiary => _colorScheme.onSurface.withValues(alpha: 0.5);

  /// Inverse text (for dark backgrounds)
  Color get textInverse => _colorScheme.onPrimary;

  /// Disabled text
  Color get textDisabled => _colorScheme.onSurface.withValues(alpha: 0.38);

  // ============================================================================
  // Border Colors
  // ============================================================================

  /// Default border
  Color get borderDefault => _colorScheme.outline;

  /// Focus border
  Color get borderFocus => _colorScheme.primary;

  /// Error border
  Color get borderError => _colorScheme.error;

  // ============================================================================
  // Status Colors
  // ============================================================================

  /// Success color
  Color get success => _colorScheme.tertiary;

  /// Warning color
  Color get warning => _colorScheme.tertiary;

  /// Error color
  Color get error => _colorScheme.error;
}
