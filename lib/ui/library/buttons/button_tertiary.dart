import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Tertiary button variant.
///
/// Used for secondary actions (e.g., Cancel, Skip).
/// Has a transparent background with text that changes on active state.
/// Uses AppTheme for colors (reads from Material ColorScheme).
class ButtonTertiary extends StatelessWidget {
  const ButtonTertiary({
    super.key,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.active = false,
    this.disabled = false,
  });

  final VoidCallback? onPressed;
  final String label;
  final bool isLoading;
  final bool active;
  final bool disabled;

  bool get isDisabled => disabled || isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return TextButton(
      onPressed: isDisabled ? null : onPressed,
      style: TextButton.styleFrom(
        backgroundColor: theme.color.buttonTertiary,
        foregroundColor: active
            ? theme.color.buttonTertiaryTextActive
            : theme.color.buttonTertiaryText,
        disabledForegroundColor: theme.color.buttonTertiaryTextDisabled,
        padding: EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Radius.md)),
        ),
        minimumSize: const Size(0, 48.0),
      ),
      child: isLoading
          ? SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  active
                      ? theme.color.buttonTertiaryTextActive
                      : theme.color.buttonTertiaryText,
                ),
              ),
            )
          : Text(
              label,
              style: const TextStyle(
                fontSize: 16.0, // TODO: Use semantic text style
                fontWeight: FontWeight.w500,
              ),
            ),
    );
  }
}
