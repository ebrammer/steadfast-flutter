import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/toolbars/toolbar_top.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';

/// Dev toolbars screen.
///
/// Showcase of toolbar components.
class DevToolbarsScreen extends StatefulWidget {
  const DevToolbarsScreen({super.key});

  @override
  State<DevToolbarsScreen> createState() => _DevToolbarsScreenState();
}

class _DevToolbarsScreenState extends State<DevToolbarsScreen> {
  bool _isSettingsSelected = false;
  bool _isRoutineSelected = false;
  bool _isFavoriteSelected = false;
  bool _isReminderSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.of(context).color.background,
      appBar: AppBar(
        title: const Text('Toolbars'),
        backgroundColor: AppTheme.of(context).color.backgroundSecondary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            _buildSection(
              title: 'ToolbarTop',
              description: 'Top toolbar component with icon buttons',
              children: [
                _buildToolbarRow(
                  'Full Toolbar (Favorite Toggle)',
                  ToolbarTop(
                    height: 56,
                    onSettings: () {
                      setState(() {
                        _isSettingsSelected = !_isSettingsSelected;
                      });
                    },
                    isSettingsSelected: _isSettingsSelected,
                    onRoutine: () {
                      setState(() {
                        _isRoutineSelected = !_isRoutineSelected;
                      });
                    },
                    isRoutineSelected: _isRoutineSelected,
                    onFavorite: () {
                      setState(() {
                        _isFavoriteSelected = !_isFavoriteSelected;
                      });
                    },
                    isFavoriteSelected: _isFavoriteSelected,
                    onReminder: () {
                      setState(() {
                        _isReminderSelected = !_isReminderSelected;
                      });
                    },
                    isReminderSelected: _isReminderSelected,
                    onSearch: () {},
                    onLogo: () {},
                  ),
                ),
                _buildToolbarRow(
                  'Left Side Only',
                  ToolbarTop(
                    height: 56,
                    onSettings: () {},
                    onRoutine: () {},
                  ),
                ),
                _buildToolbarRow(
                  'Right Side Only',
                  ToolbarTop(
                    height: 56,
                    onFavorite: () {},
                    onReminder: () {},
                    onSearch: () {},
                  ),
                ),
                _buildToolbarRow(
                  'Center Logo Only',
                  ToolbarTop(
                    height: 56,
                    onLogo: () {},
                  ),
                ),
                _buildToolbarRow(
                  'Custom Height',
                  ToolbarTop(
                    height: 64,
                    onSettings: () {},
                    onRoutine: () {},
                    onFavorite: () {},
                    onReminder: () {},
                    onSearch: () {},
                    onLogo: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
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
        const SizedBox(height: Space.xs),
        Text(
          description,
          style: TextStyle(
            fontSize: FontSize.sm,
            color: ThisColor.neutral600,
          ),
        ),
        const SizedBox(height: Space.md),
        ...children,
      ],
    );
  }

  Widget _buildToolbarRow(String label, Widget toolbar) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: FontSize.sm,
              fontWeight: FontWeight.w600,
              color: ThisColor.neutral700,
            ),
          ),
          const SizedBox(height: Space.sm),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: ThisColor.neutral200),
              borderRadius: BorderRadius.circular(4),
            ),
            child: toolbar,
          ),
        ],
      ),
    );
  }
}