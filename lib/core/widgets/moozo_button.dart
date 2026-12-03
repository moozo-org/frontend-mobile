import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

enum MoozoButtonVariant { primary, secondary, dark, ghost }

/// Full-width pill button from the design. Disabled when [onPressed] is null;
/// shows a spinner and ignores taps while [loading].
class MoozoButton extends StatelessWidget {
  const MoozoButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = MoozoButtonVariant.primary,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final MoozoButtonVariant variant;
  final bool loading;

  static const double height = 51;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final (Color bg, Color fg, BorderSide side) = !enabled && !loading
        ? (AppColors.disabled, AppColors.textDisabled, BorderSide.none)
        : switch (variant) {
            MoozoButtonVariant.primary => (
              AppColors.sage,
              AppColors.textOnDark,
              BorderSide.none,
            ),
            MoozoButtonVariant.secondary => (
              AppColors.field,
              AppColors.textPrimary,
              const BorderSide(color: AppColors.border),
            ),
            MoozoButtonVariant.dark => (
              AppColors.ink,
              AppColors.textOnDark,
              BorderSide.none,
            ),
            MoozoButtonVariant.ghost => (
              Colors.transparent,
              AppColors.terracotta,
              const BorderSide(color: AppColors.sand, width: 1.5),
            ),
          };
    final shadow = variant == MoozoButtonVariant.primary && enabled
        ? const [
            BoxShadow(
              color: Color(0x995E6E49),
              offset: Offset(0, 12),
              blurRadius: 22,
              spreadRadius: -12,
            ),
          ]
        : null;

    return Semantics(
      button: true,
      enabled: enabled && !loading,
      child: DecoratedBox(
        decoration: BoxDecoration(boxShadow: shadow, borderRadius: _radius),
        child: Material(
          color: bg,
          shape: StadiumBorder(side: side),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: loading ? null : onPressed,
            child: SizedBox(
              height: height,
              width: double.infinity,
              child: Center(
                child: loading
                    ? SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: fg,
                        ),
                      )
                    : Text(
                        label,
                        style: AppTextStyles.button.copyWith(color: fg),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static final _radius = BorderRadius.circular(999);
}
