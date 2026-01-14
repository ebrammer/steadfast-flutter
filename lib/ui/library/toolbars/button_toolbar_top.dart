import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

/// Toolbar top button component.
///
/// Icon button specifically for top toolbar use.
/// Uses toolbarTop semantic size internally.
/// Builds directly from ButtonIcon with tertiary variant and toolbar-specific defaults.
class ButtonToolbarTop extends StatelessWidget {
  const ButtonToolbarTop({
    super.key,
    required this.token,
    required this.onPressed,
    this.selected = false,
    this.disabled = false,
    this.weight,
    this.isDestructive = false,
    this.variant = Variant.tertiary,
  });

  final String token;
  final VoidCallback? onPressed;
  final bool selected;
  final bool disabled;
  final String? weight;
  final bool isDestructive;
  final Variant? variant;

  @override
  Widget build(BuildContext context) {
    // Configure selected state based on token type
    final isFavorite = token == IconToken.stateFavorite;
    final isRoutine = token == IconToken.datatypeRoutine;
    final isReminder = token == IconToken.datatypeReminder;
    final isSettings = token == IconToken.actionSettings;

    // Determine selected state properties
    Color? selectedIconColor;
    String? selectedWeight;
    Color? selectedBackgroundColor;
    Color? splashColor;
    Color? highlightColor;

    if (selected) {
      if (isFavorite) {
        selectedIconColor = ThisColor.red500;
        selectedWeight = 'fill';
      } else if (isRoutine) {
        selectedIconColor = ThisColor.cyan600;
        selectedWeight = ''; // Regular style
      } else if (isReminder) {
        selectedIconColor = ThisColor.violet600;
        selectedWeight = 'duotone';
      } else if (isSettings) {
        selectedIconColor = null; // Same color
        selectedWeight = 'fill';
        selectedBackgroundColor = Colors.transparent;
      }
    }

    // Settings button: no splash/highlight on tap (always, not just when selected)
    if (isSettings) {
      splashColor = Colors.transparent;
      highlightColor = Colors.transparent;
    }

    return ButtonIcon(
      token: token,
      onPressed: onPressed,
      size: IconSize.md,
      variant: variant,
      selected: selected,
      disabled: disabled,
      constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
      selectedIconColor: selectedIconColor,
      selectedWeight: selectedWeight,
      selectedBackgroundColor: selectedBackgroundColor,
      splashColor: splashColor,
      highlightColor: highlightColor,
      isDestructive: isDestructive,
      weight: weight, // Base weight (applies when not selected)
    );
  }
}
