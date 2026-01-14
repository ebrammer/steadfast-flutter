import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';
import 'package:steadfast_flutter/ui/theme/tokens/opacity.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Button variant types.
///
/// Defines the visual style and behavior of buttons.
enum Variant {
  /// Primary variant - prominent actions with primary-colored background.
  primary,

  /// Secondary variant - less prominent actions with gray background.
  secondary,

  /// Tertiary variant - subtle actions with transparent background.
  tertiary,

  /// Outline variant - transparent background with border.
  outline,
}

/// Button shape types.
///
/// Defines the border radius shape of buttons.
enum ButtonShape {
  /// Rectangular shape with default border radius.
  rectangular,

  /// Pill shape (fully rounded ends, like a capsule).
  pill,

  /// Circular shape (perfect circle, requires square dimensions).
  circular,
}

/// Button component.
///
/// Provides common button functionality and styling for all variants.
/// Use the `variant` parameter to specify the button style.
/// Form validation logic (like `hasContent`) should be handled externally.
///
/// Supports full customization of size, padding, and styling similar to ButtonIcon.
class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.disabled = false,
    this.variant = Variant.primary,
    this.isDestructive = false,
    this.selected = false,
    this.fontSize,
    this.padding,
    this.minimumSize,
    this.borderRadius,
    this.textStyle,
    this.shape = ButtonShape.rectangular,
    this.splashRadius,
    this.enableFeedback = true,
  });

  final VoidCallback? onPressed;
  final String label;
  final bool isLoading;
  final bool disabled;

  /// Button variant (primary, secondary, tertiary, outline).
  /// Defaults to primary.
  final Variant variant;

  /// Whether this is a destructive action (uses error color).
  final bool isDestructive;

  /// Selected state for secondary/tertiary variants.
  /// Changes background color for secondary, text color for tertiary.
  final bool selected;

  /// Font size for button text (defaults to FontSize.md).
  /// Can be a size token string ('xs', 'sm', 'md', 'lg', 'xl') or a number.
  final Object? fontSize;

  /// Padding around the button content (defaults to Space.x8 horizontal, Space.x6 vertical).
  final EdgeInsets? padding;

  /// Minimum size constraints (defaults to Size(0, 48.0)).
  final Size? minimumSize;

  /// Border radius (defaults based on shape, overrides shape if provided).
  final BorderRadius? borderRadius;

  /// Custom text style (optional, fontSize and color will be overridden if provided separately).
  final TextStyle? textStyle;

  /// Button shape (rectangular, pill, circular).
  /// Circular requires square dimensions (width == height).
  final ButtonShape shape;

  /// Splash radius for Material ripple effect (null uses Material default).
  /// Set to 0 to disable splash effect.
  final double? splashRadius;

  /// Whether to enable haptic feedback on tap (defaults to true).
  final bool enableFeedback;

  bool get isDisabled => disabled || isLoading;

  /// Static helper to get border radius based on shape.
  static BorderRadius _getBorderRadiusForShapeStatic(
    ButtonShape shape,
    Size? minimumSize,
  ) {
    switch (shape) {
      case ButtonShape.circular:
        // For circular, we'll use a very large radius
        // The actual circular shape will be enforced by minimumSize constraints
        return BorderRadius.circular(9999);
      case ButtonShape.pill:
        // Pill shape uses half the height (or width, whichever is smaller)
        final height = minimumSize?.height ?? 48.0;
        return BorderRadius.circular(height / 2);
      case ButtonShape.rectangular:
        return BorderRadius.circular(Radius.lg);
    }
  }

  /// Get font size value from fontSize parameter.
  /// Supports size token strings ('xs', 'sm', 'md', 'lg', 'xl') or numbers.
  double _getFontSizeValue() {
    if (fontSize == null) {
      return FontSize.md;
    }

    if (fontSize is double) {
      return fontSize as double;
    }

    if (fontSize is int) {
      return (fontSize as int).toDouble();
    }

    if (fontSize is String) {
      switch (fontSize as String) {
        case 'xs':
          return FontSize.xs;
        case 'sm':
          return FontSize.sm;
        case 'md':
          return FontSize.md;
        case 'lg':
          return FontSize.lg;
        case 'xl':
          return FontSize.xl;
        default:
          return FontSize.md;
      }
    }

    return FontSize.md;
  }

  ButtonStyle _getButtonStyle(BuildContext context) {
    // Use static helper to get style, ensuring consistency
    return getButtonStyleForVariant(
      context,
      variant: variant,
      disabled: disabled,
      isLoading: isLoading,
      selected: selected,
      isDestructive: isDestructive,
      padding: padding,
      minimumSize: minimumSize,
      borderRadius: borderRadius,
      shape: shape,
    );
  }

  /// Get button style for a given variant and state.
  /// Useful for creating text+icon buttons that need the same styling.
  static ButtonStyle getButtonStyleForVariant(
    BuildContext context, {
    required Variant variant,
    bool disabled = false,
    bool isLoading = false,
    bool selected = false,
    bool isDestructive = false,
    EdgeInsets? padding,
    Size? minimumSize,
    BorderRadius? borderRadius,
    ButtonShape shape = ButtonShape.rectangular,
  }) {
    final theme = AppTheme.of(context);
    final defaultPadding =
        padding ??
        EdgeInsets.symmetric(horizontal: Space.x12, vertical: Space.x8);

    // Calculate border radius based on shape if not explicitly provided
    final defaultBorderRadius =
        borderRadius ?? _getBorderRadiusForShapeStatic(shape, minimumSize);
    final defaultMinimumSize = minimumSize ?? const Size(0, Space.x24);

    // When loading, use normal colors (not disabled colors)
    final useNormalColors = isLoading;

    // Get normal foreground color
    Color normalForegroundColor;
    if (isDestructive) {
      normalForegroundColor = theme.color.error;
    } else if (variant == Variant.primary) {
      normalForegroundColor = theme.color.buttonPrimaryText;
    } else if (variant == Variant.secondary) {
      normalForegroundColor = theme.color.buttonSecondaryText;
    } else if (variant == Variant.tertiary) {
      normalForegroundColor = selected
          ? theme.color.buttonSelectedForeground
          : theme.color.buttonTertiaryText;
    } else if (variant == Variant.outline) {
      normalForegroundColor = theme.color.buttonOutlineText;
    } else {
      normalForegroundColor = theme.color.buttonPrimaryText;
    }

    final disabledForegroundColor = disabled && !useNormalColors
        ? normalForegroundColor.withValues(alpha: Alpha.disabledText)
        : normalForegroundColor;

    // Outline variant
    if (variant == Variant.outline) {
      return OutlinedButton.styleFrom(
        foregroundColor: theme.color.buttonOutlineText,
        disabledForegroundColor: disabledForegroundColor,
        side: BorderSide(
          color: (disabled && !useNormalColors)
              ? theme.color.buttonOutlineBorder.withValues(
                  alpha: Alpha.disabledBorder,
                )
              : theme.color.buttonOutlineBorder,
        ),
        elevation: 0,
        padding: defaultPadding,
        shape: RoundedRectangleBorder(borderRadius: defaultBorderRadius),
        minimumSize: defaultMinimumSize,
      );
    }

    // Tertiary variant (uses TextButton)
    if (variant == Variant.tertiary) {
      final normalBackground = selected
          ? theme.color.buttonSelectedBackground
          : theme.color.buttonTertiary;
      return TextButton.styleFrom(
        backgroundColor: normalBackground,
        foregroundColor: selected
            ? theme.color.buttonSelectedForeground
            : theme.color.buttonTertiaryText,
        disabledForegroundColor: disabledForegroundColor,
        padding: defaultPadding,
        shape: RoundedRectangleBorder(borderRadius: defaultBorderRadius),
        minimumSize: defaultMinimumSize,
      );
    }

    // Secondary variant
    if (variant == Variant.secondary) {
      final normalBackground = selected
          ? Theme.of(
              context,
            ).colorScheme.primaryContainer.withValues(alpha: Alpha.pressed)
          : theme.color.buttonSecondary;
      return FilledButton.styleFrom(
        backgroundColor: normalBackground,
        foregroundColor: theme.color.buttonSecondaryText,
        disabledBackgroundColor: useNormalColors
            ? normalBackground
            : theme.color.buttonSecondaryDisabled,
        disabledForegroundColor: disabledForegroundColor,
        elevation: 0,
        padding: defaultPadding,
        shape: RoundedRectangleBorder(borderRadius: defaultBorderRadius),
        minimumSize: defaultMinimumSize,
      );
    }

    // Primary variant (default)
    return FilledButton.styleFrom(
      backgroundColor: theme.color.buttonPrimary,
      foregroundColor: theme.color.buttonPrimaryText,
      disabledBackgroundColor: useNormalColors
          ? theme.color.buttonPrimary
          : theme.color.buttonPrimaryDisabled,
      disabledForegroundColor: disabledForegroundColor,
      elevation: 0,
      padding: defaultPadding,
      shape: RoundedRectangleBorder(borderRadius: defaultBorderRadius),
      minimumSize: defaultMinimumSize,
    );
  }

  /// Get the normal (non-disabled) foreground color for the button.
  Color _getNormalForegroundColor(BuildContext context) {
    return getNormalForegroundColorForVariant(
      context,
      variant: variant,
      selected: selected,
      isDestructive: isDestructive,
    );
  }

  /// Get normal (non-disabled) foreground color for a variant.
  /// Useful for creating text+icon buttons that need the same text color.
  static Color getNormalForegroundColorForVariant(
    BuildContext context, {
    required Variant variant,
    bool selected = false,
    bool isDestructive = false,
  }) {
    final theme = AppTheme.of(context);

    // If destructive, use error color
    if (isDestructive) {
      return theme.color.error;
    }

    // Use variant-specific defaults
    if (variant == Variant.primary) {
      return theme.color.buttonPrimaryText;
    } else if (variant == Variant.secondary) {
      return theme.color.buttonSecondaryText;
    } else if (variant == Variant.tertiary) {
      return selected
          ? theme.color.buttonSelectedForeground
          : theme.color.buttonTertiaryText;
    } else if (variant == Variant.outline) {
      return theme.color.buttonOutlineText;
    }

    // Default fallback
    return theme.color.buttonPrimaryText;
  }

  /// Get the foreground color, applying alpha when disabled (matches ButtonIcon).
  Color _getForegroundColor(BuildContext context, ButtonStyle style) {
    final normalColor = _getNormalForegroundColor(context);

    // Apply alpha to normal color when disabled
    if (disabled && !isLoading) {
      return normalColor.withValues(alpha: Alpha.disabledText);
    }

    return normalColor;
  }

  Widget _buildChild(Color foregroundColor) {
    final fontSizeValue = _getFontSizeValue();
    // Calculate text line height to maintain consistent button height
    // Uses tight line height multiplier
    final textHeight = fontSizeValue * FontSize.tight;

    // Build text style from custom textStyle or defaults
    final baseTextStyle =
        textStyle ??
        TextStyle(
          fontSize: fontSizeValue,
          fontWeight: FontWeight.w500,
          color: foregroundColor,
        );
    final finalTextStyle = baseTextStyle.copyWith(color: foregroundColor);

    return SizedBox(
      height: textHeight,
      child: isLoading
          ? Center(
              child: SizedBox(
                width: fontSizeValue,
                height: fontSizeValue,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
                ),
              ),
            )
          : Center(child: Text(label, style: finalTextStyle)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = _getButtonStyle(context);
    final foregroundColor = _getForegroundColor(context, style);

    // Create onPressed with optional haptic feedback
    VoidCallback? effectiveOnPressed = isDisabled
        ? null
        : enableFeedback
        ? () {
            HapticFeedback.mediumImpact();
            onPressed?.call();
          }
        : onPressed;

    // Control splash factory based on splashRadius
    final effectiveSplashFactory = splashRadius != null
        ? (splashRadius == 0 ? NoSplash.splashFactory : null)
        : null;

    final buttonStyle = style.copyWith(
      foregroundColor: WidgetStateProperty.all(foregroundColor),
      splashFactory: effectiveSplashFactory,
    );

    // Tertiary uses TextButton
    if (variant == Variant.tertiary) {
      return TextButton(
        onPressed: effectiveOnPressed,
        style: buttonStyle,
        child: _buildChild(foregroundColor),
      );
    }

    // Outline uses OutlinedButton
    if (variant == Variant.outline) {
      return OutlinedButton(
        onPressed: effectiveOnPressed,
        style: buttonStyle,
        child: _buildChild(foregroundColor),
      );
    }

    // Primary and Secondary use FilledButton
    return FilledButton(
      onPressed: effectiveOnPressed,
      style: buttonStyle,
      child: _buildChild(foregroundColor),
    );
  }
}
