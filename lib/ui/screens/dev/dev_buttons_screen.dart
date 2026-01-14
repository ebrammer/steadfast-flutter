import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';

/// Dev buttons screen.
///
/// Showcase of all button variants and states.
class DevButtonsScreen extends StatelessWidget {
  const DevButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.of(context).color.background,
      appBar: AppBar(
        title: const Text('Buttons'),
        backgroundColor: AppTheme.of(context).color.backgroundSecondary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            // Text Buttons - Primary
            _buildSection(
              title: 'Text Buttons - Primary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  ButtonPrimary(
                    label: 'Button',
                    onPressed: () {},
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  ButtonPrimary(
                    label: 'Button',
                    onPressed: () {},
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonPrimary(
                    label: 'Button',
                    onPressed: () {},
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonPrimary(
                    label: 'Button',
                    onPressed: () {},
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text Buttons - Secondary
            _buildSection(
              title: 'Text Buttons - Secondary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  ButtonSecondary(label: 'Button', onPressed: () {}),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  ButtonSecondary(label: 'Button', onPressed: () {}),
                ),
                _buildButtonRow(
                  'Active',
                  ButtonSecondary(
                    label: 'Button',
                    onPressed: () {},
                    active: true,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonSecondary(
                    label: 'Button',
                    onPressed: () {},
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonSecondary(
                    label: 'Button',
                    onPressed: () {},
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text Buttons - Tertiary
            _buildSection(
              title: 'Text Buttons - Tertiary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  ButtonTertiary(label: 'Button', onPressed: () {}),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  ButtonTertiary(label: 'Button', onPressed: () {}),
                ),
                _buildButtonRow(
                  'Active',
                  ButtonTertiary(
                    label: 'Button',
                    onPressed: () {},
                    active: true,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonTertiary(
                    label: 'Button',
                    onPressed: () {},
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonTertiary(
                    label: 'Button',
                    onPressed: () {},
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text Buttons - Outline
            _buildSection(
              title: 'Text Buttons - Outline',
              children: [
                _buildButtonRow(
                  'Full Width',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.outline,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.outline,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.outline,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.outline,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Icon Buttons - Primary
            _buildSection(
              title: 'Icon Buttons - Primary',
              children: [
                _buildButtonRow(
                  'Default',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.primary,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.primary,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.primary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Icon Buttons - Secondary
            _buildSection(
              title: 'Icon Buttons - Secondary',
              children: [
                _buildButtonRow(
                  'Default',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.secondary,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.secondary,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.secondary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Icon Buttons - Tertiary
            _buildSection(
              title: 'Icon Buttons - Tertiary',
              children: [
                _buildButtonRow(
                  'Default',
                  ButtonIcon(
                    token: IconToken.actionRepeat,
                    onPressed: () {},
                    variant: Variant.tertiary,
                  ),
                ),
                _buildButtonRow(
                  'Selected',
                  ButtonIcon(
                    token: IconToken.actionRepeat,
                    onPressed: () {},
                    variant: Variant.tertiary,
                    selected: true,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonIcon(
                    token: IconToken.actionRepeat,
                    onPressed: () {},
                    variant: Variant.tertiary,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonIcon(
                    token: IconToken.actionRepeat,
                    onPressed: () {},
                    variant: Variant.tertiary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Icon Buttons - Outline
            _buildSection(
              title: 'Icon Buttons - Outline',
              children: [
                _buildButtonRow(
                  'Default',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.outline,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.outline,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  ButtonIcon(
                    token: IconToken.actionAdd,
                    onPressed: () {},
                    variant: Variant.outline,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text + Icon Buttons - Primary
            _buildSection(
              title: 'Text + Icon Buttons - Primary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.primary,
                    isFullWidth: true,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.primary,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.primary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text + Icon Buttons - Secondary
            _buildSection(
              title: 'Text + Icon Buttons - Secondary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.secondary,
                    isFullWidth: true,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.secondary,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.secondary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text + Icon Buttons - Tertiary
            _buildSection(
              title: 'Text + Icon Buttons - Tertiary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.tertiary,
                    isFullWidth: true,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.tertiary,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.tertiary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.xl),

            // Text + Icon Buttons - Outline
            _buildSection(
              title: 'Text + Icon Buttons - Outline',
              children: [
                _buildButtonRow(
                  'Full Width',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.outline,
                    isFullWidth: true,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.outline,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  _buildIconButton(
                    context,
                    label: 'Button',
                    iconToken: IconToken.actionAdd,
                    variant: Variant.outline,
                    disabled: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(
    BuildContext context, {
    required String label,
    required String iconToken,
    required Variant variant,
    bool disabled = false,
    bool isFullWidth = false,
  }) {
    final theme = AppTheme.of(context);

    final Widget icon = AppIcon(
      token: iconToken,
      size: IconSize.sm,
      color: _getIconColor(context, theme, variant, disabled),
    );

    final buttonStyle = _getButtonStyle(context, theme, variant, disabled);
    final width = isFullWidth ? double.infinity : null;

    if (variant == Variant.outline) {
      return SizedBox(
        width: width,
        child: OutlinedButton.icon(
          onPressed: disabled ? null : () {},
          style: buttonStyle,
          icon: icon,
          label: Text(
            label,
            style: TextStyle(
              fontSize: FontSize.md,
              fontWeight: FontWeight.w500,
              color: _getTextColor(context, theme, variant, disabled),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: width,
      child: FilledButton.icon(
        onPressed: disabled ? null : () {},
        style: buttonStyle,
        icon: icon,
        label: Text(
          label,
          style: TextStyle(
            fontSize: FontSize.md,
            fontWeight: FontWeight.w500,
            color: _getTextColor(context, theme, variant, disabled),
          ),
        ),
      ),
    );
  }

  Color _getTextColor(
    BuildContext context,
    AppTheme theme,
    Variant variant,
    bool disabled,
  ) {
    if (disabled) {
      if (variant == Variant.primary) {
        return theme.color.buttonPrimaryTextDisabled;
      } else if (variant == Variant.secondary) {
        return theme.color.buttonSecondaryTextDisabled;
      } else if (variant == Variant.tertiary) {
        return theme.color.buttonTertiaryTextDisabled;
      } else if (variant == Variant.outline) {
        return theme.color.buttonOutlineTextDisabled;
      }
    }

    if (variant == Variant.primary) {
      return theme.color.buttonPrimaryText;
    } else if (variant == Variant.secondary) {
      return theme.color.buttonSecondaryText;
    } else if (variant == Variant.tertiary) {
      return theme.color.buttonTertiaryText;
    } else if (variant == Variant.outline) {
      return theme.color.buttonOutlineText;
    }

    return Theme.of(context).colorScheme.onSurface;
  }

  Color _getIconColor(
    BuildContext context,
    AppTheme theme,
    Variant variant,
    bool disabled,
  ) {
    if (disabled) {
      if (variant == Variant.primary) {
        return theme.color.buttonPrimaryTextDisabled;
      } else if (variant == Variant.secondary) {
        return theme.color.buttonSecondaryIconDisabled;
      } else if (variant == Variant.tertiary) {
        return theme.color.buttonTertiaryIconDisabled;
      } else if (variant == Variant.outline) {
        return theme.color.buttonOutlineIconDisabled;
      }
    }

    if (variant == Variant.primary) {
      return theme.color.buttonPrimaryText;
    } else if (variant == Variant.secondary) {
      return theme.color.buttonSecondaryIcon;
    } else if (variant == Variant.tertiary) {
      return theme.color.buttonTertiaryIcon;
    } else if (variant == Variant.outline) {
      return theme.color.buttonOutlineIcon;
    }

    return Theme.of(context).colorScheme.onSurface;
  }

  ButtonStyle _getButtonStyle(
    BuildContext context,
    AppTheme theme,
    Variant variant,
    bool disabled,
  ) {
    if (variant == Variant.outline) {
      return OutlinedButton.styleFrom(
        foregroundColor: theme.color.buttonOutlineText,
        disabledForegroundColor: theme.color.buttonOutlineTextDisabled,
        side: BorderSide(
          color: disabled
              ? theme.color.buttonOutlineBorder.withValues(alpha: 0.38)
              : theme.color.buttonOutlineBorder,
          width: 1,
        ),
        elevation: 0,
        padding: EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Radius.md)),
        ),
        minimumSize: const Size(0, 48.0),
      );
    }

    Color backgroundColor;
    Color disabledBackgroundColor;

    if (variant == Variant.primary) {
      backgroundColor = theme.color.buttonPrimary;
      disabledBackgroundColor = theme.color.buttonPrimaryDisabled;
    } else if (variant == Variant.secondary) {
      backgroundColor = theme.color.buttonSecondary;
      disabledBackgroundColor = theme.color.buttonSecondaryDisabled;
    } else {
      backgroundColor = theme.color.buttonTertiary;
      disabledBackgroundColor = Colors.transparent;
    }

    return FilledButton.styleFrom(
      backgroundColor: disabled ? disabledBackgroundColor : backgroundColor,
      foregroundColor: _getTextColor(context, theme, variant, disabled),
      disabledBackgroundColor: disabledBackgroundColor,
      disabledForegroundColor: _getTextColor(context, theme, variant, true),
      elevation: 0,
      padding: EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.md),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radius.md),
      ),
      minimumSize: const Size(0, 48.0),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: FontSize.xl,
            fontWeight: FontWeight.w700,
            color: ThisColor.neutral900,
          ),
        ),
        const SizedBox(height: Space.md),
        ...children,
      ],
    );
  }

  Widget _buildButtonRow(
    String label,
    Widget button, {
    bool isFullWidth = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: FontSize.sm,
                color: ThisColor.neutral600,
              ),
            ),
          ),
          isFullWidth ? Expanded(child: button) : button,
        ],
      ),
    );
  }
}
