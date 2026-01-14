/// Design tokens for opacity/alpha values.
///
/// State-specific opacity levels used throughout the UI for disabled states,
/// overlays, and other visual effects.
class Alpha {
  Alpha._();

  // Disabled states
  /// Opacity for disabled text content (buttons, labels, etc.)
  static const double disabledText = 0.40;

  /// Opacity for disabled icons
  static const double disabledIcon = 0.40;

  /// Opacity for disabled backgrounds
  static const double disabledBackground = 0.40;

  /// Opacity for disabled borders
  static const double disabledBorder = 0.30;

  // Interactive states
  /// Opacity for hover states
  static const double hover = 0.08;

  /// Opacity for pressed states
  static const double pressed = 0.12;

  /// Opacity for focus states
  static const double focus = 0.12;

  /// Opacity for selected states
  static const double selected = 0.1;

  /// Opacity for subtle overlays
  static const double overlaySubtle = 0.05;

  // Content hierarchy
  /// Opacity for secondary text content
  static const double textSecondary = 0.7;

  /// Opacity for tertiary text content
  static const double textTertiary = 0.5;

  /// Opacity for disabled text (general, not button-specific)
  static const double textDisabled = 0.38;
}
