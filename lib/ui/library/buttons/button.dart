import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';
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

/// Base button class.
///
/// Provides common button functionality and styling.
/// Can be used directly with variant parameter, or extended by specific variants
/// (Primary, Secondary, Tertiary) that override getButtonStyle.
/// Buttons read colors from Theme.of(context).colorScheme for Material integration.
class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.disabled = false,
    this.variant,
    this.isDestructive = false,
  });

  final VoidCallback? onPressed;
  final String label;
  final bool isLoading;
  final bool disabled;

  /// Button variant (primary, secondary, tertiary, outline).
  /// Sets default background and text colors based on variant.
  /// Can be overridden by variant-specific implementations.
  final Variant? variant;

  /// Whether this is a destructive action (uses error color).
  /// Defaults to error color for text/foreground unless overridden.
  final bool isDestructive;

  bool get isDisabled => disabled || isLoading;

  /// Get the button style from Material ColorScheme
  ButtonStyle getButtonStyle(BuildContext context) {
    // If outline variant, provide default outline style
    if (variant == Variant.outline) {
      final theme = AppTheme.of(context);
      return OutlinedButton.styleFrom(
        foregroundColor: theme.color.buttonOutlineText,
        disabledForegroundColor: theme.color.buttonOutlineTextDisabled,
        side: BorderSide(
          color: disabled
              ? theme.color.buttonOutlineBorder.withValues(alpha: 0.38)
              : theme.color.buttonOutlineBorder,
        ),
        elevation: 0,
        padding: EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Radius.md)),
        ),
        minimumSize: const Size(0, 48.0),
      );
    }
    // Default implementation - subclasses should override
    return FilledButton.styleFrom();
  }

  Color _getForegroundColor(BuildContext context, ButtonStyle style) {
    final theme = AppTheme.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    // If destructive, use error color
    if (isDestructive) {
      return theme.color.error;
    }

    // Use style's foreground color if available
    final styleForeground = style.foregroundColor?.resolve({});
    if (styleForeground != null) {
      return styleForeground;
    }

    // Use variant-specific defaults
    if (variant == Variant.primary) {
      return theme.color.buttonPrimaryText;
    } else if (variant == Variant.secondary) {
      return theme.color.buttonSecondaryText;
    } else if (variant == Variant.tertiary) {
      return theme.color.buttonTertiaryText;
    } else if (variant == Variant.outline) {
      return theme.color.buttonOutlineText;
    }

    // Default fallback
    return colorScheme.onPrimary;
  }

  @override
  Widget build(BuildContext context) {
    final style = getButtonStyle(context);
    final foregroundColor = _getForegroundColor(context, style);

    // Use OutlinedButton for outline variant, FilledButton for others
    if (variant == Variant.outline) {
      return OutlinedButton(
        onPressed: isDisabled ? null : onPressed,
        style: style.copyWith(
          foregroundColor: WidgetStateProperty.all(foregroundColor),
        ),
        child: isLoading
            ? SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
                ),
              )
            : Text(
                label,
                style: TextStyle(
                  fontSize: FontSize.md,
                  fontWeight: FontWeight.w500,
                  color: foregroundColor,
                ),
              ),
      );
    }

    return FilledButton(
      onPressed: isDisabled ? null : onPressed,
      style: style.copyWith(
        foregroundColor: WidgetStateProperty.all(foregroundColor),
      ),
      child: isLoading
          ? SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
              ),
            )
          : Text(
              label,
              style: TextStyle(
                fontSize: FontSize.md,
                fontWeight: FontWeight.w500,
                color: foregroundColor,
              ),
            ),
    );
  }
}
