import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_buttons_screen.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_icons_screen.dart';
import 'package:steadfast_flutter/ui/screens/dev/dev_toolbars_screen.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThisColor.white,
      appBar: AppBar(
        title: const Text('Design System'),
        backgroundColor: ThisColor.neutral50,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(Space.x8),
          children: [
            Text(
              'Components',
              style: TextStyle(
                fontSize: FontSize.xl2,
                fontWeight: FontWeight.w700,
                color: ThisColor.neutral900,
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
    return Card(
      margin: EdgeInsets.only(bottom: Space.x6),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: FontSize.lg,
            fontWeight: FontWeight.w600,
            color: ThisColor.neutral900,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(fontSize: FontSize.sm, color: ThisColor.neutral600),
        ),
        trailing: Icon(Icons.chevron_right, color: ThisColor.neutral400),
        onTap: onTap,
      ),
    );
  }
}
