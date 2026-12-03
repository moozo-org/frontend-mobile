import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

/// "Question ? **Action**" line: [lead] in grey, [action] bold and tappable.
class MoozoTextLink extends StatelessWidget {
  const MoozoTextLink({
    super.key,
    this.lead,
    required this.action,
    required this.onTap,
  });

  final String? lead;
  final String action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final base = AppTextStyles.bodySmall.copyWith(
      color: AppColors.textSecondary,
    );
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Text.rich(
          TextSpan(
            children: [
              if (lead != null) TextSpan(text: '$lead '),
              TextSpan(
                text: action,
                style: AppTextStyles.link.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          style: base,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
