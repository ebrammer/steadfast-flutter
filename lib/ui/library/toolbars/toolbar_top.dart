import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/brand/button_brand.dart';
import 'package:steadfast_flutter/ui/library/toolbars/button_toolbar_top.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

/// Top toolbar component.
///
/// Simple app bar replacement with flat design.
/// Provides a container with background color for toolbar content.
class ToolbarTop extends StatelessWidget {
  const ToolbarTop({
    super.key,
    this.width,
    required this.height,
    this.onSettings,
    this.isSettingsSelected = false,
    this.onRoutine,
    this.isRoutineSelected = false,
    this.onFavorite,
    this.isFavoriteSelected = false,
    this.onReminder,
    this.isReminderSelected = false,
    this.onSearch,
    this.onLogo,
  });

  final double? width;
  final double height;
  final VoidCallback? onSettings;
  final bool isSettingsSelected;
  final VoidCallback? onRoutine;
  final bool isRoutineSelected;
  final VoidCallback? onFavorite;
  final bool isFavoriteSelected;
  final VoidCallback? onReminder;
  final bool isReminderSelected;
  final VoidCallback? onSearch;
  final VoidCallback? onLogo;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Container(
      width: width ?? double.infinity,
      height: height,
      color: theme.color.background,
      child: Stack(
        children: [
          // Left side: Settings + Routines
          if (onSettings != null || onRoutine != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onSettings != null)
                    ButtonToolbarTop(
                      token: IconToken.actionSettings,
                      onPressed: onSettings,
                      selected: isSettingsSelected,
                    ),
                  if (onRoutine != null)
                    ButtonToolbarTop(
                      token: IconToken.datatypeRoutine,
                      onPressed: onRoutine,
                      selected: isRoutineSelected,
                    ),
                ],
              ),
            ),
          // Right side: Favorites + Reminders + Search
          if (onFavorite != null || onReminder != null || onSearch != null)
            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onFavorite != null)
                    ButtonToolbarTop(
                      token: IconToken.stateFavorite,
                      onPressed: onFavorite,
                      selected: isFavoriteSelected,
                    ),
                  if (onReminder != null)
                    ButtonToolbarTop(
                      token: IconToken.datatypeReminder,
                      onPressed: onReminder,
                      selected: isReminderSelected,
                    ),
                  if (onSearch != null)
                    ButtonToolbarTop(
                      token: IconToken.actionSearch,
                      onPressed: onSearch,
                    ),
                ],
              ),
            ),
          // Center: Logo (if provided)
          if (onLogo != null) Align(child: ButtonBrand(onPressed: onLogo)),
        ],
      ),
    );
  }
}
