import 'package:flutter/material.dart';
import 'package:steadfast_flutter/ui/theme/app_theme.dart';
import 'package:steadfast_flutter/ui/theme/icons/app_icon.dart';
import 'package:steadfast_flutter/ui/theme/tokens/border.dart'
    as border_tokens;
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';
import 'package:steadfast_flutter/ui/theme/tokens/radius.dart';
import 'package:steadfast_flutter/ui/theme/tokens/space.dart';

/// Form text field component.
///
/// Material-backed text field styled to match Forui's text field pattern.
class FormTextField extends StatefulWidget {
  const FormTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.description,
    this.error,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.obscureText = false,
    this.clearable,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.textAlign = TextAlign.start,
  }) : assert(
         controller == null || initialValue == null,
         'Provide either controller or initialValue, not both.',
       );

  /// Optional external controller.
  final TextEditingController? controller;

  /// Initial value when controller is not provided.
  final String? initialValue;

  /// Optional label above the field.
  final Widget? label;

  /// Placeholder text.
  final String? hint;

  /// Optional helper text below the field.
  final Widget? description;

  /// Optional error text below the field (overrides description).
  final Widget? error;

  /// Enables or disables the field.
  final bool enabled;

  /// When true, the field is read-only but still focusable.
  final bool readOnly;

  /// Autofocuses the field when built.
  final bool autofocus;

  /// Obscures the text (password).
  final bool obscureText;

  /// Whether to show a clear button.
  final bool Function(TextEditingValue value)? clearable;

  /// Change callback.
  final ValueChanged<String>? onChanged;

  /// Submit callback.
  final ValueChanged<String>? onSubmitted;

  /// Keyboard type.
  final TextInputType? keyboardType;

  /// Text capitalization behavior.
  final TextCapitalization textCapitalization;

  /// Input action.
  final TextInputAction? textInputAction;

  /// Maximum lines.
  final int? maxLines;

  /// Minimum lines.
  final int? minLines;

  /// Maximum length.
  final int? maxLength;

  /// Text alignment.
  final TextAlign textAlign;

  @override
  State<FormTextField> createState() => _FormTextFieldState();
}

class _FormTextFieldState extends State<FormTextField> {
  TextEditingController? _controller;
  bool _ownsController = false;

  @override
  void initState() {
    super.initState();
    _configureController(initial: true);
  }

  @override
  void didUpdateWidget(FormTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _configureController(initial: false);
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(_handleControllerChange);
    if (_ownsController) {
      _controller?.dispose();
    }
    super.dispose();
  }

  void _configureController({required bool initial}) {
    if (!initial) {
      _controller?.removeListener(_handleControllerChange);
      if (_ownsController) {
        _controller?.dispose();
      }
    }

    if (widget.controller != null) {
      _controller = widget.controller;
      _ownsController = false;
    } else {
      _controller = TextEditingController(text: widget.initialValue ?? '');
      _ownsController = true;
    }

    _controller?.addListener(_handleControllerChange);
  }

  void _handleControllerChange() {
    if (mounted) {
      setState(() {});
    }
  }

  bool get _showClearButton {
    if (!widget.enabled || widget.readOnly) {
      return false;
    }
    final TextEditingValue? value = _controller?.value;
    if (value == null) {
      return false;
    }
    return widget.clearable?.call(value) ?? false;
  }

  void _handleClear() {
    _controller?.clear();
    widget.onChanged?.call('');
  }

  InputBorder _buildBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(Radius.md),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppTheme theme = AppTheme.of(context);
    final Color borderDefault = theme.color.borderDefault;
    final Color borderFocus = theme.color.borderFocus;
    final Color borderError = theme.color.borderError;
    final Color textSecondary = theme.color.textSecondary;
    final Color textTertiary = theme.color.textTertiary;
    final Color textDisabled = theme.color.textDisabled;
    final Color fillColor = widget.enabled
        ? theme.color.backgroundSecondary
        : theme.color.backgroundTertiary;

    final TextStyle labelStyle = theme.text.meta.copyWith(
      color: widget.enabled ? textSecondary : textDisabled,
    );
    final TextStyle descriptionStyle = theme.text.meta.copyWith(
      color: widget.enabled ? textTertiary : textDisabled,
    );
    final TextStyle errorStyle = theme.text.meta.copyWith(
      color: theme.color.error,
    );

    final InputDecoration decoration = InputDecoration(
      hintText: widget.hint,
      hintStyle: theme.text.bodySecondary.copyWith(
        color: widget.enabled ? textTertiary : textDisabled,
      ),
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: Space.x8,
        vertical: Space.x6,
      ),
      enabledBorder: _buildBorder(borderDefault, border_tokens.Border.thin),
      focusedBorder: _buildBorder(borderFocus, border_tokens.Border.medium),
      disabledBorder: _buildBorder(borderDefault, border_tokens.Border.thin),
      errorBorder: _buildBorder(borderError, border_tokens.Border.thin),
      focusedErrorBorder: _buildBorder(borderError, border_tokens.Border.medium),
      suffixIcon: _showClearButton
          ? IconButton(
              onPressed: _handleClear,
              icon: AppIcon(
                token: IconToken.actionClear,
                color: widget.enabled ? textSecondary : textDisabled,
              ),
              padding: const EdgeInsets.all(Space.x2),
              constraints: const BoxConstraints(
                minWidth: Space.x12,
                minHeight: Space.x12,
              ),
            )
          : null,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          DefaultTextStyle.merge(style: labelStyle, child: widget.label!)
        else
          const SizedBox.shrink(),
        if (widget.label != null) const SizedBox(height: Space.x2),
        TextField(
          controller: _controller,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          autofocus: widget.autofocus,
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          textCapitalization: widget.textCapitalization,
          textInputAction: widget.textInputAction,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          textAlign: widget.textAlign,
          style: theme.text.bodyPrimary.copyWith(
            color: widget.enabled ? theme.color.textPrimary : textDisabled,
          ),
          decoration: decoration,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
        ),
        if (widget.error != null) const SizedBox(height: Space.x2),
        if (widget.error != null)
          DefaultTextStyle.merge(style: errorStyle, child: widget.error!)
        else if (widget.description != null) ...[
          const SizedBox(height: Space.x2),
          DefaultTextStyle.merge(
            style: descriptionStyle,
            child: widget.description!,
          ),
        ],
      ],
    );
  }
}
