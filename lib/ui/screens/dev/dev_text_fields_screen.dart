import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/forms/forms.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Dev text fields screen.
///
/// Visual catalog for form text field variants.
class DevTextFieldsScreen extends StatefulWidget {
  const DevTextFieldsScreen({super.key});

  @override
  State<DevTextFieldsScreen> createState() => _DevTextFieldsScreenState();
}

class _DevTextFieldsScreenState extends State<DevTextFieldsScreen> {
  final TextEditingController _clearableController = TextEditingController(
    text: 'Clear me',
  );

  @override
  void dispose() {
    _clearableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppTheme theme = AppTheme.of(context);

    return Scaffold(
      backgroundColor: theme.color.background,
      appBar: AppBar(
        title: const Text('Text Fields'),
        backgroundColor: theme.color.backgroundSecondary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Space.x8),
          children: [
            _buildSectionTitle(context, 'Default'),
            const SizedBox(height: Space.x4),
            const FormTextField(label: Text('Email'), hint: 'jane@doe.com'),
            const SizedBox(height: Space.x12),
            _buildSectionTitle(context, 'With description'),
            const SizedBox(height: Space.x4),
            const FormTextField(
              label: Text('Username'),
              hint: 'JaneDoe',
              description: Text('Use the same name as your profile.'),
            ),
            const SizedBox(height: Space.x12),
            _buildSectionTitle(context, 'With error'),
            const SizedBox(height: Space.x4),
            const FormTextField(
              label: Text('Password'),
              hint: 'Minimum 8 characters',
              error: Text('Password does not meet requirements.'),
              obscureText: true,
            ),
            const SizedBox(height: Space.x12),
            _buildSectionTitle(context, 'Clearable'),
            const SizedBox(height: Space.x4),
            FormTextField(
              label: const Text('Search'),
              hint: 'Type to search',
              controller: _clearableController,
              clearable: (value) => value.text.isNotEmpty,
            ),
            const SizedBox(height: Space.x12),
            _buildSectionTitle(context, 'Disabled'),
            const SizedBox(height: Space.x4),
            const FormTextField(
              label: Text('Disabled'),
              hint: 'Not editable',
              enabled: false,
              initialValue: 'Read only text',
            ),
            const SizedBox(height: Space.x12),
            _buildSectionTitle(context, 'Multiline'),
            const SizedBox(height: Space.x4),
            const FormTextField(
              label: Text('Notes'),
              hint: 'Write a few sentences...',
              maxLines: 4,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final AppTheme theme = AppTheme.of(context);

    return Text(
      title,
      style: theme.text.bodyPrimary.copyWith(
        fontWeight: FontWeight.w600,
        color: theme.color.textPrimary,
      ),
    );
  }
}
