import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Form action bar component.
///
/// Reusable bottom action bar for forms with:
/// - Left side: Optional action icon buttons
/// - Right side: Cancel and primary action buttons
class FormActionBar extends StatelessWidget {
  const FormActionBar({
    super.key,
    this.leftActions,
    required this.onCancel,
    required this.onPrimary,
    required this.primaryLabel,
    this.primaryLoading = false,
    this.primaryDisabled = false,
    this.cancelDisabled = false,
    this.cancelShape,
    this.cancelPadding,
    this.cancelMinimumSize,
    this.primaryShape,
    this.primaryPadding,
    this.primaryMinimumSize,
  });

  /// Left side action buttons (icon buttons).
  final List<Widget>? leftActions;

  /// Cancel button callback.
  final VoidCallback onCancel;

  /// Primary action button callback.
  final VoidCallback? onPrimary;

  /// Primary button label.
  final String primaryLabel;

  /// Primary button loading state.
  final bool primaryLoading;

  /// Primary button disabled state.
  final bool primaryDisabled;

  /// Cancel button disabled state.
  final bool cancelDisabled;

  /// Cancel button shape override.
  final ButtonShape? cancelShape;

  /// Cancel button padding override.
  final EdgeInsets? cancelPadding;

  /// Cancel button minimum size override.
  final Size? cancelMinimumSize;

  /// Primary button shape override.
  final ButtonShape? primaryShape;

  /// Primary button padding override.
  final EdgeInsets? primaryPadding;

  /// Primary button minimum size override.
  final Size? primaryMinimumSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Space.x8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side: Action buttons
          if (leftActions != null && leftActions!.isNotEmpty)
            Row(children: leftActions!)
          else
            const SizedBox.shrink(),
          // Right side: Cancel and Primary buttons
          Row(
            children: [
              Button(
                onPressed: cancelDisabled ? null : onCancel,
                label: 'Cancel',
                variant: Variant.tertiary,
                disabled: cancelDisabled,
                shape: cancelShape ?? ButtonShape.rectangular,
                padding: cancelPadding,
                minimumSize: cancelMinimumSize,
              ),
              const SizedBox(width: Space.x4),
              Button(
                onPressed: onPrimary,
                label: primaryLabel,
                isLoading: primaryLoading,
                disabled: primaryDisabled,
                shape: primaryShape ?? ButtonShape.rectangular,
                padding: primaryPadding,
                minimumSize: primaryMinimumSize,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
