import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/button.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Primary button variant.
///
/// Used for main actions (e.g., Create, Save, Submit).
/// Uses AppTheme for colors (reads from Material ColorScheme).
class ButtonPrimary extends Button {
  const ButtonPrimary({
    super.key,
    required super.onPressed,
    required super.label,
    super.isLoading = false,
    this.hasContent = true,
    super.disabled = false,
  });

  final bool hasContent;

  @override
  bool get isDisabled => disabled || isLoading || !hasContent;

  @override
  ButtonStyle getButtonStyle(BuildContext context) {
    final theme = AppTheme.of(context);

    return FilledButton.styleFrom(
      backgroundColor: hasContent
          ? theme.color.buttonPrimary
          : theme.color.buttonPrimaryDisabled,
      foregroundColor: theme.color.buttonPrimaryText,
      disabledBackgroundColor: theme.color.buttonPrimaryDisabled,
      disabledForegroundColor: theme.color.buttonPrimaryTextDisabled,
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
