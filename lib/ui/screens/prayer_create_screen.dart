import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/library/forms/form_action_bar.dart';
import 'package:steadfast_flutter/ui/theme/tokens/color.dart';
import 'package:steadfast_flutter/ui/theme/tokens/opacity.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';
import 'package:steadfast_flutter/ui/theme/tokens/font_size.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';

/// Prayer create screen.
///
/// Allows users to create a new prayer with a title and content.
/// Recreated from React Native version for practical design system testing.
class PrayerCreateScreen extends StatefulWidget {
  const PrayerCreateScreen({super.key});

  @override
  State<PrayerCreateScreen> createState() => _PrayerCreateScreenState();
}

class _PrayerCreateScreenState extends State<PrayerCreateScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  bool _isMultiAdd = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  bool get _hasContent =>
      _titleController.text.trim().isNotEmpty ||
      _contentController.text.trim().isNotEmpty;

  Future<void> _handleCreate() async {
    // TODO: Implement actual prayer creation logic
    setState(() => _isLoading = true);
    await Future.delayed(
      const Duration(milliseconds: 500),
    ); // Simulate API call
    setState(() => _isLoading = false);

    if (_isMultiAdd) {
      // Clear form and stay on page for multi-add
      _titleController.clear();
      _contentController.clear();
    } else {
      // Navigate away for single add
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThisColor.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: Space.x8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title input
                    TextField(
                      controller: _titleController,
                      autofocus: true,
                      enabled: !_isLoading,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      maxLength: 45,
                      style: TextStyle(
                        fontSize: FontSize.xl3,
                        fontWeight: FontWeight.w600,
                        height: FontSize.tight,
                        color: ThisColor.neutral900,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Prayer Title',
                        hintStyle: TextStyle(
                          color: ThisColor.neutral500,
                          fontSize: FontSize.xl3,
                          fontWeight: FontWeight.w600,
                        ),
                        border: InputBorder.none,
                        counterText: '',
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: Space.x6),
                    // Content input
                    TextField(
                      controller: _contentController,
                      enabled: !_isLoading,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      style: TextStyle(
                        fontSize: 20.0,
                        height: 1.5,
                        color: ThisColor.neutral900,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Tap here to add details',
                        hintStyle: TextStyle(
                          color: ThisColor.neutral500,
                          fontSize: 20.0,
                        ),
                        border: InputBorder.none,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom action bar
            FormActionBar(
              leftActions: [
                // Add relationships button (placeholder)
                ButtonIcon(
                  token: IconToken.actionAdd,
                  size: IconSize.md,
                  padding: const EdgeInsets.all(Space.x6),
                  onPressed: () {
                    // TODO: Implement relationships
                  },

                  variant: Variant.secondary,
                  borderRadius: BorderRadius.circular(Radius.circle),
                  disabled: _isLoading,
                ),
                const SizedBox(width: Space.x6),
                // Multi-add toggle button
                ButtonIcon(
                  token: IconToken.actionRepeat,
                  onPressed: () {
                    setState(() => _isMultiAdd = !_isMultiAdd);
                  },
                  variant: Variant.tertiary,
                  selected: _isMultiAdd,
                  disabled: _isLoading,
                  selectedBackgroundColor: Theme.of(
                    context,
                  ).colorScheme.primary,
                  selectedIconColor: ThisColor.white,
                  splashColor: null,
                ),
              ],
              onCancel: () => Navigator.of(context).pop(),
              onPrimary: _hasContent ? _handleCreate : null,
              primaryLabel: 'Create',
              primaryLoading: _isLoading,
              primaryDisabled: !_hasContent,
              cancelDisabled: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}
