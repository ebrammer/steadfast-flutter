import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/button_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

/// Brand logo button component.
///
/// Button for the brand logo/mark.
/// Uses ButtonIcon directly with brand-specific defaults.
/// No press color changes - just the brand mark.
class ButtonBrand extends StatelessWidget {
  const ButtonBrand({
    super.key,
    required this.onPressed,
    this.disabled = false,
    this.size,
  });

  /// Callback when button is pressed.
  final VoidCallback? onPressed;

  /// Disabled state.
  final bool disabled;

  /// Icon size (optional, defaults to IconSize.md).
  /// Can be a size token string ('xs', 'sm', 'md', 'lg', 'xl') or a number.
  final Object? size;

  @override
  Widget build(BuildContext context) {
    return ButtonIcon(
      token: IconToken.brandLogo,
      onPressed: onPressed,
      size: size ?? IconSize.lg,
      disabled: disabled,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
    );
  }
}
