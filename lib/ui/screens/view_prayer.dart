import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/library/buttons/buttons.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/border.dart' as border_tokens;
import 'package:steadfast_flutter/ui/theme/tokens/icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';
import 'package:steadfast_flutter/ui/theme/tokens/motion.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Prayer detail mockup screen.
///
/// This is a visual playground for layout, spacing, and typography.
/// All content is placeholder and intentionally dumb.
class ViewPrayerScreen extends StatefulWidget {
  const ViewPrayerScreen({super.key});

  @override
  State<ViewPrayerScreen> createState() => _ViewPrayerScreenState();
}

class _ViewPrayerScreenState extends State<ViewPrayerScreen> {
  bool _showActions = false;

  void _toggleActions() {
    setState(() {
      _showActions = !_showActions;
    });
  }

  void _hideActions() {
    if (!_showActions) {
      return;
    }
    setState(() {
      _showActions = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Scaffold(
      backgroundColor: theme.color.background,
      body: SafeArea(
        child: GestureDetector(
          onTap: _hideActions,
          child: Stack(
            children: [_buildContent(context), _buildActionRail(context)],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final theme = AppTheme.of(context);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: Space.x8),
      children: [
        const SizedBox(height: Space.x6),
        _buildTopBar(context),
        const SizedBox(height: Space.x12),
        _buildQuickAdd(theme),
        const SizedBox(height: Space.x12),
        _buildPrayerTitle(theme),
        const SizedBox(height: Space.x6),
        _buildPrayerBody(theme),
        const SizedBox(height: Space.x8),
        _buildMetaRow(theme),
        const SizedBox(height: Space.x8),
        _buildDivider(theme),
        const SizedBox(height: Space.x8),
        _buildTimelineSection(theme),
        const SizedBox(height: Space.x12),
        _buildFooterActions(context),
        const SizedBox(height: Space.x16),
        _buildNoteComposer(theme),
        const SizedBox(height: Space.x12),
      ],
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ButtonIcon(
          token: IconToken.navArrowLeft,
          onPressed: () => Navigator.of(context).maybePop(),
          variant: Variant.tertiary,
          shape: ButtonShape.circular,
        ),
        Row(
          children: [
            ButtonIcon(
              token: IconToken.actionMore,
              onPressed: _toggleActions,
              variant: Variant.tertiary,
              selected: _showActions,
              shape: ButtonShape.circular,
            ),
            const SizedBox(width: Space.x2),
            ButtonIcon(
              token: IconToken.actionShowHistory,
              onPressed: () {},
              variant: Variant.tertiary,
              shape: ButtonShape.circular,
            ),
            const SizedBox(width: Space.x2),
            ButtonIcon(
              token: IconToken.actionCheck,
              onPressed: () {},
              variant: Variant.outline,
              shape: ButtonShape.circular,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAdd(AppTheme theme) {
    return Column(
      children: [
        ButtonIcon(
          token: IconToken.actionAdd,
          onPressed: () {},
          variant: Variant.secondary,
          shape: ButtonShape.circular,
          size: IconSize.lg,
          constraints: const BoxConstraints(
            minWidth: Space.x16,
            minHeight: Space.x16,
          ),
        ),
        const SizedBox(height: Space.x4),
        Text('Add', style: theme.text.meta),
      ],
    );
  }

  Widget _buildPrayerTitle(AppTheme theme) {
    return Center(
      child: Text(
        'Aaronic Blessing',
        style: theme.text.titlePrimary,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildPrayerBody(AppTheme theme) {
    return Center(
      child: Text(
        'The Lord bless you and keep you.\n'
        'The Lord make his face to shine upon you and\n'
        'be gracious to you.\n'
        'The Lord lift up his countenance upon you\n'
        'and give you peace.',
        style: theme.text.bodyPrimary,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildMetaRow(AppTheme theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Began: Jan 4, 2025', style: theme.text.meta),
        const SizedBox(width: Space.x8),
        Text('Prayed: Jan 2', style: theme.text.meta),
      ],
    );
  }

  Widget _buildDivider(AppTheme theme) {
    return Container(
      height: border_tokens.Border.thin,
      color: theme.color.borderDefault,
    );
  }

  Widget _buildTimelineSection(AppTheme theme) {
    return Column(
      children: [
        Text('Jan 4, 2025', style: theme.text.meta),
        const SizedBox(height: Space.x6),
        Container(
          decoration: BoxDecoration(
            color: theme.color.backgroundSecondary,
            borderRadius: BorderRadius.circular(Radius.lg),
          ),
          padding: const EdgeInsets.all(Space.x8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: Space.x12,
                    height: Space.x12,
                    decoration: BoxDecoration(
                      color: theme.color.background,
                      borderRadius: BorderRadius.circular(Radius.circle),
                    ),
                    child: Center(
                      child: AppIcon(
                        token: IconToken.datatypeScripture,
                        size: IconSize.sm,
                        color: theme.color.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.x6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Numbers 6:22-27', style: theme.text.titlePrimary),
                        const SizedBox(height: Space.x4),
                        Text(
                          'The Lord spoke to Moses, saying, “Speak to Aaron '
                          'and his sons, saying, Thus you shall bl…”',
                          style: theme.text.bodySecondary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Space.x6),
              Button(
                label: 'Show more',
                onPressed: () {},
                variant: Variant.tertiary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooterActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Button(label: 'Share', onPressed: () {}, variant: Variant.tertiary),
        Button(
          label: 'Delete',
          onPressed: () {},
          variant: Variant.tertiary,
          isDestructive: true,
        ),
      ],
    );
  }

  Widget _buildNoteComposer(AppTheme theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.color.backgroundSecondary,
        borderRadius: BorderRadius.circular(Radius.lg),
      ),
      padding: const EdgeInsets.all(Space.x6),
      child: Row(
        children: [
          ButtonIcon(
            token: IconToken.actionAdd,
            onPressed: () {},
            variant: Variant.tertiary,
            shape: ButtonShape.circular,
          ),
          const SizedBox(width: Space.x4),
          Expanded(
            child: Text('Note details', style: theme.text.bodySecondary),
          ),
          const SizedBox(width: Space.x4),
          ButtonIcon(
            token: IconToken.actionSend,
            onPressed: () {},
            variant: Variant.secondary,
            shape: ButtonShape.circular,
          ),
        ],
      ),
    );
  }

  Widget _buildActionRail(BuildContext context) {
    final theme = AppTheme.of(context);
    final duration = Duration(milliseconds: Motion.durationFast);

    return Align(
      alignment: Alignment.centerRight,
      child: AnimatedSlide(
        offset: _showActions ? Offset.zero : const Offset(1, 0),
        duration: duration,
        curve: Motion.curveEaseOut,
        child: AnimatedOpacity(
          opacity: _showActions ? 1 : 0,
          duration: duration,
          child: Container(
            width: Space.x20,
            margin: const EdgeInsets.only(right: Space.x4),
            padding: const EdgeInsets.symmetric(
              vertical: Space.x6,
              horizontal: Space.x2,
            ),
            decoration: BoxDecoration(
              color: theme.color.backgroundSecondary,
              borderRadius: BorderRadius.circular(Radius.circle),
              border: Border.all(color: theme.color.borderDefault),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                _RailButton(token: IconToken.stateFavorite, selected: true),
                _RailButton(token: IconToken.actionShare),
                _RailButton(token: IconToken.actionCheck),
                _RailButton(token: IconToken.datatypeReminder),
                _RailButton(token: IconToken.datatypeTag),
                _RailButton(token: IconToken.stateArchive),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RailButton extends StatelessWidget {
  const _RailButton({required this.token, this.selected = false});

  final String token;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.x2),
      child: ButtonIcon(
        token: token,
        onPressed: () {},
        variant: Variant.tertiary,
        selected: selected,
        shape: ButtonShape.circular,
        constraints: const BoxConstraints(
          minWidth: Space.x12,
          minHeight: Space.x12,
        ),
      ),
    );
  }
}
