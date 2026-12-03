import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

/// One-time code input drawn as [length] boxes. A single hidden text field
/// takes the input, so paste and the iOS/Android SMS code autofill work.
class MoozoCodeInput extends StatefulWidget {
  const MoozoCodeInput({
    super.key,
    required this.semanticLabel,
    this.length = 6,
    this.onChanged,
    this.onCompleted,
  });

  final String semanticLabel;
  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<MoozoCodeInput> createState() => _MoozoCodeInputState();
}

class _MoozoCodeInputState extends State<MoozoCodeInput> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;
    return Stack(
      children: [
        Row(
          children: [
            for (var i = 0; i < widget.length; i++) ...[
              if (i > 0) const SizedBox(width: 9),
              Expanded(child: _box(i, code)),
            ],
          ],
        ),
        Positioned.fill(
          child: Semantics(
            label: widget.semanticLabel,
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                autofocus: true,
                keyboardType: TextInputType.number,
                autofillHints: const [AutofillHints.oneTimeCode],
                showCursor: false,
                enableInteractiveSelection: false,
                maxLength: widget.length,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  counterText: '',
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
                onChanged: (v) {
                  setState(() {});
                  widget.onChanged?.call(v);
                  if (v.length == widget.length) widget.onCompleted?.call(v);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _box(int i, String code) {
    final filled = i < code.length;
    final active =
        _focus.hasFocus && i == code.length.clamp(0, widget.length - 1);
    final highlight = filled || active;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      height: 58,
      decoration: BoxDecoration(
        color: highlight ? AppColors.surface : AppColors.field,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlight ? AppColors.sage : AppColors.border,
          width: 1.5,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        filled ? code[i] : '',
        style: AppTextStyles.headlineSmall.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
