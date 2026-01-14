import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/icons/icon_tokens_helper.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Dev icons screen.
///
/// Showcase of all available icons organized by category.
class DevIconsScreen extends StatelessWidget {
  const DevIconsScreen({super.key});

  static const List<String> _sizes = ['xs', 'sm', 'md', 'lg', 'xl'];

  @override
  Widget build(BuildContext context) {
    final iconGroups = IconTokensHelper.getTokensByCategory();
    final sortedCategories = iconGroups.keys.toList()..sort();

    return Scaffold(
      backgroundColor: ThisColor.white,
      appBar: AppBar(
        title: const Text('Icons'),
        backgroundColor: ThisColor.neutral50,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(Space.x8),
          children: [
            Text(
              'Browse all available icons organized by semantic function.',
              style: TextStyle(
                fontSize: FontSize.sm,
                color: ThisColor.neutral600,
              ),
            ),
            const SizedBox(height: Space.x12),
            ...sortedCategories.map((category) {
              final tokens = iconGroups[category] ?? [];
              return _buildIconGroup(context, category, tokens);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildIconGroup(
    BuildContext context,
    String category,
    List<String> tokens,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: Space.x12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: TextStyle(
              fontSize: FontSize.lg,
              fontWeight: FontWeight.w600,
              color: ThisColor.neutral900,
            ),
          ),
          const SizedBox(height: Space.x6),
          Container(
            decoration: BoxDecoration(
              color: ThisColor.neutral50,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: EdgeInsets.all(Space.x6),
            child: Column(
              children: [
                for (int i = 0; i < tokens.length; i++) ...[
                  _buildIconRow(tokens[i]),
                  if (i < tokens.length - 1)
                    Divider(height: Space.x8, color: ThisColor.neutral200),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconRow(String token) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Space.x6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Token name
          Text(
            token,
            style: TextStyle(
              fontSize: FontSize.xs,
              fontFamily: 'monospace',
              color: ThisColor.neutral900,
            ),
          ),
          const SizedBox(height: Space.x4),
          // Icon sizes
          Row(
            children: _sizes.map((size) {
              return Padding(
                padding: EdgeInsets.only(right: Space.x6),
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Center(
                    child: AppIcon(token: token, size: size),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
