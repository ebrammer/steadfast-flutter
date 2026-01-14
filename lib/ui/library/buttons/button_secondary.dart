import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/button.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Secondary button variant.
///
/// Used for secondary actions with gray scale background.
/// Uses AppTheme for colors (reads from Material ColorScheme).
class ButtonSecondary extends Button {
  const ButtonSecondary({
    super.key,
    required super.onPressed,
    required super.label,
    super.isLoading = false,
    this.active = false,
    super.disabled = false,
  });

  final bool active;

  @override
  ButtonStyle getButtonStyle(BuildContext context) {
    final theme = AppTheme.of(context);

    return FilledButton.styleFrom(
      backgroundColor: active
          ? theme.color.backgroundTertiary
          : theme.color.buttonSecondary,
      foregroundColor: theme.color.buttonSecondaryText,
      disabledBackgroundColor: theme.color.buttonSecondaryDisabled,
      disabledForegroundColor: theme.color.buttonSecondaryTextDisabled,
      elevation: 0,
      padding: EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.md,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(Radius.md)),
      ),
      minimumSize: const Size(0, 48.0),
    );
  }
}
