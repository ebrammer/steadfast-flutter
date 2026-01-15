import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Dev typography screen.
///
/// Visual reference for semantic typography styles.
class DevTypographyScreen extends StatelessWidget {
  const DevTypographyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Scaffold(
      backgroundColor: theme.color.background,
      appBar: AppBar(
        title: const Text('Typography'),
        backgroundColor: theme.color.backgroundSecondary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Space.x8),
          children: [
            _buildSample(
              label: 'Title Primary',
              style: theme.text.titlePrimary,
              sample: 'Aaronic Blessing',
            ),
            _buildSample(
              label: 'Body Primary',
              style: theme.text.bodyPrimary,
              sample:
                  'The Lord bless you and keep you. The Lord make his face to '
                  'shine upon you and be gracious to you.',
            ),
            _buildSample(
              label: 'Body Secondary',
              style: theme.text.bodySecondary,
              sample:
                  'The Lord lift up his countenance upon you and give you peace.',
            ),
            _buildSample(
              label: 'Meta',
              style: theme.text.meta,
              sample: 'Began: Jan 4, 2025 · Prayed: Jan 2',
            ),
            _buildSample(
              label: 'Action',
              style: theme.text.action,
              sample: 'Show more',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSample({
    required String label,
    required TextStyle style,
    required String sample,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.x12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: style),
          const SizedBox(height: Space.x4),
          Text(sample, style: style),
        ],
      ),
    );
  }
}
