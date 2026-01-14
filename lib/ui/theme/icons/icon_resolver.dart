import 'package:steadfast_flutter/ui/theme/icons/custom/custom_mapping.dart';
import 'package:steadfast_flutter/ui/theme/icons/phosphor_mapping.dart';

/// Unified icon resolution result.
///
/// Can represent either a custom icon widget builder or a Phosphor icon.
enum IconResolutionType {
  custom,
  phosphor,
}

/// Unified icon resolution.
class UnifiedIconResolution {
  const UnifiedIconResolution.custom(this.customResolution)
      : phosphorResolution = null,
        type = IconResolutionType.custom;

  const UnifiedIconResolution.phosphor(this.phosphorResolution)
      : customResolution = null,
        type = IconResolutionType.phosphor;

  final CustomIconResolution? customResolution;
  final IconResolution? phosphorResolution;
  final IconResolutionType type;
}

/// Resolves icon tokens to icons.
///
/// Checks custom icons first, then falls back to Phosphor icons.
/// This matches the React composePacks pattern (custom > Phosphor).
UnifiedIconResolution? resolveIcon(String token, {String? weight}) {
  final customResolution = resolveCustomIcon(token);
  if (customResolution != null) {
    return UnifiedIconResolution.custom(customResolution);
  }

  final phosphorResolution = resolvePhosphorIcon(token, weight: weight);
  if (phosphorResolution != null) {
    return UnifiedIconResolution.phosphor(phosphorResolution);
  }

  return null;
}