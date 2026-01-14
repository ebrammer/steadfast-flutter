import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';
import 'package:steadfast_flutter/ui/theme/tokens/opacity.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';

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
          padding: const EdgeInsets.all(Space.x8),
          children: [
            // Text Buttons - Primary
            _buildSection(
              title: 'Text Buttons - Primary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  Button(label: 'Button', onPressed: () {}),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  Button(label: 'Button', onPressed: () {}),
                ),
                _buildButtonRow(
                  'Loading',
                  Button(label: 'Button', onPressed: () {}, isLoading: true),
                ),
                _buildButtonRow(
                  'Disabled',
                  Button(label: 'Button', onPressed: () {}, disabled: true),
                ),
              ],
            ),
            const SizedBox(height: Space.x12),

            // Text Buttons - Secondary
            _buildSection(
              title: 'Text Buttons - Secondary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.secondary,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.secondary,
                  ),
                ),
                _buildButtonRow(
                  'Selected',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.secondary,
                    selected: true,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.secondary,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.secondary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.x12),

            // Text Buttons - Tertiary
            _buildSection(
              title: 'Text Buttons - Tertiary',
              children: [
                _buildButtonRow(
                  'Full Width',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.tertiary,
                  ),
                  isFullWidth: true,
                ),
                _buildButtonRow(
                  'Condensed',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.tertiary,
                  ),
                ),
                _buildButtonRow(
                  'Selected',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.tertiary,
                    selected: true,
                  ),
                ),
                _buildButtonRow(
                  'Loading',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.tertiary,
                    isLoading: true,
                  ),
                ),
                _buildButtonRow(
                  'Disabled',
                  Button(
                    label: 'Button',
                    onPressed: () {},
                    variant: Variant.tertiary,
                    disabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
            const SizedBox(height: Space.x12),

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
    // Use Button's static helper for style
    final buttonStyle = Button.getButtonStyleForVariant(
      context,
      variant: variant,
      disabled: disabled,
    );

    // Get normal text color and apply alpha if disabled (matches Button logic)
    final normalTextColor = Button.getNormalForegroundColorForVariant(
      context,
      variant: variant,
    );
    final textColor = disabled
        ? normalTextColor.withValues(alpha: Alpha.disabledText)
        : normalTextColor;

    // Get normal icon color and apply alpha if disabled (matches ButtonIcon logic)
    final theme = Theme.of(context);
    final appTheme = AppTheme.of(context);
    Color normalIconColor;
    if (variant == Variant.primary) {
      normalIconColor = theme.colorScheme.onPrimary;
    } else if (variant == Variant.secondary) {
      normalIconColor = appTheme.color.buttonSecondaryIcon;
    } else if (variant == Variant.tertiary) {
      normalIconColor = appTheme.color.buttonTertiaryIcon;
    } else if (variant == Variant.outline) {
      normalIconColor = appTheme.color.buttonOutlineIcon;
    } else {
      normalIconColor = theme.colorScheme.onSurface;
    }
    final iconColor = disabled
        ? normalIconColor.withValues(alpha: Alpha.disabledIcon)
        : normalIconColor;

    final Widget icon = AppIcon(
      token: iconToken,
      size: IconSize.sm,
      color: iconColor,
    );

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
              color: textColor,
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
            color: textColor,
          ),
        ),
      ),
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
        const SizedBox(height: Space.x6),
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
      padding: EdgeInsets.only(bottom: Space.x6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: const TextStyle(fontSize: FontSize.sm)),
          ),
          isFullWidth ? Expanded(child: button) : button,
        ],
      ),
    );
  }
}
