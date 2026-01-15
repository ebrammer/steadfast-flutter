import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_buttons_screen.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_icons_screen.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_toolbars_screen.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_text_fields_screen.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_typography_screen.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Dev theme screen.
///
/// Visual library for design system components.
class DevThemeScreen extends StatelessWidget {
  const DevThemeScreen({super.key});

  void _navigateToButtons(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const DevButtonsScreen()));
  }

  void _navigateToIcons(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const DevIconsScreen()));
  }

  void _navigateToToolbars(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const DevToolbarsScreen()));
  }

  void _navigateToTypography(BuildContext context) {
    Navigator.of(
      context,
    ).push(
      MaterialPageRoute(builder: (context) => const DevTypographyScreen()),
    );
  }

  void _navigateToTextFields(BuildContext context) {
    Navigator.of(
      context,
    ).push(
      MaterialPageRoute(builder: (context) => const DevTextFieldsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Scaffold(
      backgroundColor: theme.color.background,
      appBar: AppBar(
        title: const Text('Design System'),
        backgroundColor: theme.color.backgroundSecondary,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(Space.x8),
          children: [
            Text(
              'Components',
              style: TextStyle(
                fontSize: theme.text.titlePrimary.fontSize,
                fontWeight: theme.text.titlePrimary.fontWeight,
                color: theme.color.textPrimary,
              ),
            ),
            const SizedBox(height: Space.x8),
            _buildSectionCard(
              context,
              title: 'Buttons',
              description: 'Primary, Secondary, Tertiary variants',
              onTap: () => _navigateToButtons(context),
            ),
            _buildSectionCard(
              context,
              title: 'Icons',
              description: 'All available icons organized by category',
              onTap: () => _navigateToIcons(context),
            ),
            _buildSectionCard(
              context,
              title: 'Toolbars',
              description: 'Top toolbar components',
              onTap: () => _navigateToToolbars(context),
            ),
            _buildSectionCard(
              context,
              title: 'Typography',
              description: 'Semantic text styles',
              onTap: () => _navigateToTypography(context),
            ),
            _buildSectionCard(
              context,
              title: 'Text Fields',
              description: 'Forui-style input fields',
              onTap: () => _navigateToTextFields(context),
            ),
            // TODO: Add more component sections as needed
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    final theme = AppTheme.of(context);

    return Card(
      margin: EdgeInsets.only(bottom: Space.x6),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: theme.text.bodyPrimary.fontSize,
            fontWeight: theme.text.titlePrimary.fontWeight,
            color: theme.color.textPrimary,
          ),
        ),
        subtitle: Text(
          description,
          style: theme.text.bodySecondary,
        ),
        trailing: AppIcon(
          token: IconToken.navCaretRight,
          color: theme.color.textTertiary,
        ),
        onTap: onTap,
      ),
    );
  }
}
