import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'moozo_icon.dart';

/// Form field from the design: label above, filled box, optional hint below.
/// Colors per state (idle / focus / error) come from the app theme.
/// With [obscure], it becomes a password field with a show/hide eye.
class MoozoTextField extends StatefulWidget {
  const MoozoTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.placeholder,
    this.validator,
    this.obscure = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
    this.enabled = true,
  });

  final String label;
  final TextEditingController? controller;

  /// Help text under the field, e.g. the password rules.
  final String? hint;

  /// Greyed text inside the empty field.
  final String? placeholder;
  final FormFieldValidator<String>? validator;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;

  @override
  State<MoozoTextField> createState() => _MoozoTextFieldState();
}

class _MoozoTextFieldState extends State<MoozoTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.label, style: AppTextStyles.label),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: _hidden,
          enableSuggestions: !widget.obscure,
          autocorrect: !widget.obscure,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          onFieldSubmitted: widget.onSubmitted,
          enabled: widget.enabled,
          style: AppTextStyles.input,
          cursorColor: AppColors.sage,
          decoration: InputDecoration(
            hintText: widget.placeholder,
            suffixIcon: widget.obscure
                ? IconButton(
                    onPressed: () => setState(() => _hidden = !_hidden),
                    tooltip: _hidden ? l10n.passwordShow : l10n.passwordHide,
                    icon: MoozoIcon(
                      _hidden ? MoozoIcons.eye : MoozoIcons.eyeOff,
                      size: 18,
                      color: AppColors.terracotta,
                    ),
                  )
                : null,
          ),
        ),
        // Outside the decoration so it lines up with the label, as designed.
        if (widget.hint != null) ...[
          const SizedBox(height: 6),
          Text(widget.hint!, style: AppTextStyles.caption),
        ],
      ],
    );
  }
}
