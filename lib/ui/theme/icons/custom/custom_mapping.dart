import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/icons/custom/custom_icons.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

/// Custom icon widget builder.
///
/// Creates a custom icon widget with the specified properties.
typedef CustomIconBuilder = Widget Function({
  required double size,
  Color? color,
  String? weight,
  Color? duotoneSecondaryColor,
  double? duotoneSecondaryOpacity,
});

/// Custom icon resolution result.
class CustomIconResolution {
  const CustomIconResolution({
    required this.builder,
    this.useDuotone = false,
    this.duotoneColor,
    this.duotoneOpacity,
  });

  final CustomIconBuilder builder;
  final bool useDuotone;
  final Color? duotoneColor;
  final double? duotoneOpacity;
}

/// Mapping from icon tokens to custom icons.
CustomIconResolution? resolveCustomIcon(String token) {
  CustomIconBuilder? builder;
  bool useDuotone = false;
  Color? duotoneColor;
  double? duotoneOpacity;

  switch (token) {
    case IconToken.brandLogo:
      builder = ({required size, color, weight, duotoneSecondaryColor, duotoneSecondaryOpacity}) {
        return SteadfastLogoIcon(size: size, color: color);
      };
      break;
    case IconToken.datatypeScripture:
      builder = ({required size, color, weight, duotoneSecondaryColor, duotoneSecondaryOpacity}) {
        return BibleIcon(
          size: size,
          color: color,
          weight: weight,
          duotoneSecondaryColor: duotoneSecondaryColor,
          duotoneSecondaryOpacity: duotoneSecondaryOpacity ?? 0.4,
        );
      };
      break;
    case IconToken.datatypeScriptureFill:
      builder = ({required size, color, weight, duotoneSecondaryColor, duotoneSecondaryOpacity}) {
        return BibleFillIcon(size: size, color: color);
      };
      break;
    case IconToken.planWholeBible:
      builder = ({required size, color, weight, duotoneSecondaryColor, duotoneSecondaryOpacity}) {
        return BibleIcon(
          size: size,
          color: color,
          weight: weight,
          duotoneSecondaryColor: duotoneSecondaryColor,
          duotoneSecondaryOpacity: duotoneSecondaryOpacity ?? 0.4,
        );
      };
      break;
    case IconToken.gameBlank:
      builder = ({required size, color, weight, duotoneSecondaryColor, duotoneSecondaryOpacity}) {
        return BlankIcon(size: size, color: color);
      };
      break;
    default:
      return null;
  }

  return CustomIconResolution(
    builder: builder,
    useDuotone: useDuotone,
    duotoneColor: duotoneColor,
    duotoneOpacity: duotoneOpacity,
  );
}