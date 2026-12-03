import 'package:flutter/widgets.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

/// Horizontal rule with a word in the middle ("— ou —").
class MoozoOrDivider extends StatelessWidget {
  const MoozoOrDivider(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: SizedBox(height: 1, child: ColoredBox(color: AppColors.border)),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            text,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ),
        line,
      ],
    );
  }
}
