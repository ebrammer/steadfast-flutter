import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:steadfast_flutter/core/logging/log.dart';
import 'package:steadfast_flutter/ui/theme/icons/icon_resolver.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';

/// App icon widget.
///
/// Renders icons using semantic tokens.
/// Icons are resolved from custom icons first, then Phosphor icons.
class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.token,
    this.size,
    this.color,
    this.semanticLabel,
    this.weight,
  });

  /// Icon token (semantic identifier).
  final String token;

  /// Icon size (defaults to IconSize.md).
  /// Can be a size token string ('xs', 'sm', 'md', 'lg', 'xl') or a number.
  final Object? size;

  /// Icon color.
  final Color? color;

  /// Semantic label for accessibility.
  final String? semanticLabel;

  /// Icon weight/style (e.g., 'fill' for filled icons, 'duotone' for duotone icons).
  /// For custom icons: passed as string weight.
  /// For Phosphor icons: selects the appropriate icon data (fill/duotone style).
  final String? weight;

  @override
  Widget build(BuildContext context) {
    final resolution = resolveIcon(token, weight: weight);

    if (resolution == null) {
      log.w('Icon not found: $token');
      return const SizedBox.shrink();
    }

    final sizeValue = _getSizeValue();
    final iconColor = color ?? Theme.of(context).iconTheme.color;

    switch (resolution.type) {
      case IconResolutionType.custom:
        final custom = resolution.customResolution!;
        return custom.builder(
          size: sizeValue,
          color: iconColor,
          weight: weight ?? (custom.useDuotone ? 'duotone' : null),
          duotoneSecondaryColor: custom.duotoneColor,
          duotoneSecondaryOpacity: custom.duotoneOpacity,
        );
      case IconResolutionType.phosphor:
        final phosphor = resolution.phosphorResolution!;
        // When duotone, use the same color for primary and secondary
        return PhosphorIcon(
          phosphor.iconData,
          size: sizeValue,
          color: iconColor,
          semanticLabel: semanticLabel,
          duotoneSecondaryColor: iconColor, // Same as primary color
          duotoneSecondaryOpacity: 0.2, // Global default for all duotone icons
        );
    }
  }

  double _getSizeValue() {
    if (size == null) {
      return IconSize.md;
    }

    if (size is double) {
      return size as double;
    }

    if (size is int) {
      return (size as int).toDouble();
    }

    if (size is String) {
      switch (size as String) {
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
}
