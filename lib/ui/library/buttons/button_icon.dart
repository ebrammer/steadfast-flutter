import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:steadfast_flutter/ui/library/buttons/button.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';

/// Base custom icon button widget.
///
/// Provides full Material Design features (ripple, focus, hover, accessibility)
/// with complete flexibility for sizing, spacing, and custom states.
/// Supports selected/active states with custom backgrounds.
class ButtonIcon extends StatefulWidget {
  const ButtonIcon({
    super.key,
    required this.token,
    required this.onPressed,
    this.size,
    this.variant,
    this.isDestructive = false,
    this.iconColor,
    this.activeIconColor,
    this.backgroundColor,
    this.selectedBackgroundColor,
    this.selectedWeight,
    this.selected = false,
    this.disabled = false,
    this.isLoading = false,
    this.tooltip,
    this.padding,
    this.constraints,
    this.borderRadius,
    this.semanticLabel,
    this.autofocus = false,
    this.splashColor,
    this.highlightColor,
    this.weight,
  });

  /// Icon token (semantic identifier).
  final String token;

  /// Callback when button is pressed.
  final VoidCallback? onPressed;

  /// Icon size (defaults to IconSize.md).
  /// Can be a size token string ('xs', 'sm', 'md', 'lg', 'xl') or a number.
  final Object? size;

  /// Button variant (primary, secondary, tertiary).
  /// Sets default background and icon colors based on variant.
  /// Can be overridden by explicit iconColor/backgroundColor.
  final Variant? variant;

  /// Whether this is a destructive action (uses error color for icon).
  /// Defaults to error color unless iconColor is explicitly provided.
  final bool isDestructive;

  /// Icon color (optional, uses theme default if not provided).
  final Color? iconColor;

  /// Icon color when selected (optional, uses iconColor if not provided).
  final Color? activeIconColor;

  /// Background color (optional, uses transparent if not provided).
  final Color? backgroundColor;

  /// Background color when selected (optional, uses backgroundColor if not provided).
  final Color? selectedBackgroundColor;

  /// Icon weight/style when selected (optional).
  /// If not provided, defaults to 'fill' when selected.
  /// Use empty string '' to explicitly keep regular style even when selected.
  final String? selectedWeight;

  /// Selected state (for toggle/selected buttons with background).
  final bool selected;

  /// Disabled state.
  final bool disabled;

  /// Loading state (shows spinner overlay, disables interaction).
  final bool isLoading;

  /// Tooltip text (optional, shown on hover/long press).
  final String? tooltip;

  /// Padding around the icon (defaults to EdgeInsets.zero).
  final EdgeInsets? padding;

  /// Size constraints (optional, defaults to 40x40 minimum).
  final BoxConstraints? constraints;

  /// Border radius (defaults to Radius.circle for circular buttons).
  final BorderRadius? borderRadius;

  /// Semantic label for accessibility.
  final String? semanticLabel;

  /// Whether to autofocus for keyboard navigation.
  final bool autofocus;

  /// Splash color for ripple effect (optional, uses theme default if not provided).
  final Color? splashColor;

  /// Highlight color for press effect (optional, uses theme default if not provided).
  final Color? highlightColor;

  /// Icon weight/style (e.g., 'fill' for filled icons, 'duotone' for duotone icons).
  /// If not provided, defaults to 'fill' when selected, null otherwise.
  /// Use empty string '' to explicitly keep regular style even when selected.
  final String? weight;

  @override
  State<ButtonIcon> createState() => _ButtonIconState();
}

class _ButtonIconState extends State<ButtonIcon> {
  bool _isHovered = false;
  bool _isFocused = false;
  bool _isPressed = false;

  bool get _isInteractive =>
      !widget.disabled && !widget.isLoading && widget.onPressed != null;

  Color _getIconColor(BuildContext context, ThemeData theme) {
    final appTheme = AppTheme.of(context);

    if (widget.disabled) {
      // Use variant-specific disabled color if variant is set
      if (widget.variant == Variant.secondary) {
        return appTheme.color.buttonSecondaryIconDisabled;
      } else if (widget.variant == Variant.tertiary) {
        return appTheme.color.buttonTertiaryIconDisabled;
      } else if (widget.variant == Variant.outline) {
        return appTheme.color.buttonOutlineIconDisabled;
      }
      return theme.iconTheme.color?.withValues(alpha: 0.38) ??
          theme.colorScheme.onSurface.withValues(alpha: 0.38);
    }

    // Use activeIconColor when selected, otherwise use iconColor
    if (widget.selected && widget.activeIconColor != null) {
      return widget.activeIconColor!;
    }

    // If iconColor is explicitly provided, use it
    if (widget.iconColor != null) {
      return widget.iconColor!;
    }

    // If destructive, use error color
    if (widget.isDestructive) {
      return appTheme.color.error;
    }

    // Use variant-specific colors
    if (widget.variant == Variant.primary) {
      return theme.colorScheme.onPrimary;
    } else if (widget.variant == Variant.secondary) {
      return appTheme.color.buttonSecondaryIcon;
    } else if (widget.variant == Variant.tertiary) {
      return widget.selected
          ? appTheme.color.buttonTertiaryIconActive
          : appTheme.color.buttonTertiaryIcon;
    } else if (widget.variant == Variant.outline) {
      return appTheme.color.buttonOutlineIcon;
    }

    // Default fallback
    return theme.iconTheme.color ?? theme.colorScheme.onSurface;
  }

  Color _getBackgroundColor(BuildContext context, ThemeData theme) {
    final appTheme = AppTheme.of(context);

    if (widget.disabled) {
      return Colors.transparent;
    }

    // If backgroundColor is explicitly provided, use it (but still apply state changes)
    Color? baseBackgroundColor = widget.backgroundColor;

    // If no explicit backgroundColor, use variant defaults
    if (baseBackgroundColor == null && widget.variant != null) {
      if (widget.variant == Variant.primary) {
        baseBackgroundColor = appTheme.color.buttonPrimary;
      } else if (widget.variant == Variant.secondary) {
        baseBackgroundColor = appTheme.color.buttonSecondary;
      } else if (widget.variant == Variant.tertiary) {
        baseBackgroundColor = appTheme.color.buttonTertiary;
      } else if (widget.variant == Variant.outline) {
        baseBackgroundColor = appTheme.color.buttonOutline;
      }
    }

    // If backgroundColor is explicitly transparent, don't apply state changes
    final isTransparent = baseBackgroundColor == Colors.transparent;

    if (widget.selected) {
      // Use selectedBackgroundColor if provided, otherwise use baseBackgroundColor or default
      return widget.selectedBackgroundColor ??
          baseBackgroundColor ??
          theme.colorScheme.primaryContainer.withValues(alpha: 0.12);
    }

    if (_isPressed) {
      if (isTransparent) {
        return Colors.transparent;
      }
      return baseBackgroundColor?.withValues(alpha: 0.1) ??
          theme.colorScheme.onSurface.withValues(alpha: 0.1);
    }

    if (_isHovered || _isFocused) {
      if (isTransparent) {
        return Colors.transparent;
      }
      return baseBackgroundColor?.withValues(alpha: 0.05) ??
          theme.colorScheme.onSurface.withValues(alpha: 0.05);
    }

    return baseBackgroundColor ?? Colors.transparent;
  }

  String? _getWeight() {
    // When selected, use selectedWeight if provided
    if (widget.selected && widget.selectedWeight != null) {
      // Empty string means "regular" (explicitly not fill/duotone)
      return widget.selectedWeight!.isEmpty ? null : widget.selectedWeight;
    }

    // Otherwise, use weight if provided
    if (widget.weight != null) {
      // Empty string means "regular" (explicitly not fill/duotone)
      return widget.weight!.isEmpty ? null : widget.weight;
    }

    // If not provided, default to 'fill' when selected
    return widget.selected ? 'fill' : null;
  }

  double _getSizeValue() {
    if (widget.size == null) {
      return IconSize.md;
    }

    if (widget.size is double) {
      return widget.size as double;
    }

    if (widget.size is int) {
      return (widget.size as int).toDouble();
    }

    if (widget.size is String) {
      switch (widget.size as String) {
        case 'xs':
          return IconSize.xs;
        case 'sm':
          return IconSize.sm;
        case 'md':
          return IconSize.md;
        case 'lg':
          return IconSize.lg;
        case 'xl':
          return IconSize.xl;
        default:
          return IconSize.md;
      }
    }

    return IconSize.md;
  }

  BorderRadius _getBorderRadius() {
    // If explicitly provided, use it
    if (widget.borderRadius != null) {
      return widget.borderRadius!;
    }

    // Use variant-specific defaults
    if (widget.variant == Variant.primary ||
        widget.variant == Variant.secondary ||
        widget.variant == Variant.outline) {
      // Primary, secondary, and outline use rounded corners
      return BorderRadius.circular(Radius.md);
    }

    // Tertiary and no variant default to circular
    return BorderRadius.circular(Radius.circle);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = _getIconColor(context, theme);
    final backgroundColor = _getBackgroundColor(context, theme);
    final sizeValue = _getSizeValue();
    final padding = widget.padding ?? EdgeInsets.zero;
    final constraints =
        widget.constraints ?? const BoxConstraints(minWidth: 40, minHeight: 40);
    final borderRadius = _getBorderRadius();

    Widget button = Semantics(
      label: widget.semanticLabel,
      button: true,
      enabled: _isInteractive,
      selected: widget.selected,
      child: Focus(
        autofocus: widget.autofocus,
        onFocusChange: (hasFocus) {
          setState(() => _isFocused = hasFocus);
        },
        child: MouseRegion(
          onEnter: _isInteractive
              ? (_) => setState(() => _isHovered = true)
              : null,
          onExit: _isInteractive
              ? (_) => setState(() => _isHovered = false)
              : null,
          cursor: _isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: ConstrainedBox(
            constraints: constraints,
            child: Material(
              color: backgroundColor,
              borderRadius: borderRadius,
              child: InkWell(
                onTap: _isInteractive
                    ? () {
                        HapticFeedback.mediumImpact();
                        widget.onPressed?.call();
                      }
                    : null,
                onTapDown: _isInteractive
                    ? (_) => setState(() => _isPressed = true)
                    : null,
                onTapUp: _isInteractive
                    ? (_) => setState(() => _isPressed = false)
                    : null,
                onTapCancel: _isInteractive
                    ? () => setState(() => _isPressed = false)
                    : null,
                borderRadius: borderRadius,
                splashColor:
                    widget.splashColor ??
                    theme.colorScheme.primary.withValues(alpha: 0.12),
                highlightColor:
                    widget.highlightColor ??
                    theme.colorScheme.primary.withValues(alpha: 0.08),
                child: Container(
                  padding: padding,
                  decoration: BoxDecoration(
                    borderRadius: borderRadius,
                    border: widget.variant == Variant.outline
                        ? Border.all(
                            color: widget.disabled
                                ? AppTheme.of(context).color.buttonOutlineBorder
                                      .withValues(alpha: 0.38)
                                : AppTheme.of(
                                    context,
                                  ).color.buttonOutlineBorder,
                          )
                        : null,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (widget.isLoading)
                        SizedBox(
                          width: sizeValue * 0.6,
                          height: sizeValue * 0.6,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              iconColor,
                            ),
                          ),
                        )
                      else
                        AppIcon(
                          token: widget.token,
                          size: sizeValue,
                          color: iconColor,
                          semanticLabel: widget.semanticLabel,
                          weight: _getWeight(),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // Wrap with tooltip if provided
    if (widget.tooltip != null && widget.tooltip!.isNotEmpty) {
      button = Tooltip(message: widget.tooltip!, child: button);
    }

    return button;
  }
}
