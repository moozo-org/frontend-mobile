import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/l10n.dart';
import '../utils/app_colors.dart';
import 'moozo_icon.dart';

/// Small rounded-square icon button (back arrow, settings…).
class MoozoSquareButton extends StatelessWidget {
  const MoozoSquareButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 38,
  });

  /// The back arrow; pops the current route unless [onPressed] is given.
  factory MoozoSquareButton.back(
    BuildContext context, {
    VoidCallback? onPressed,
  }) => MoozoSquareButton(
    icon: MoozoIcons.back,
    tooltip: context.l10n.commonBack,
    onPressed: onPressed ?? () => context.pop(),
  );

  final MoozoIcons icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(size * 0.31),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: MoozoIcon(icon, size: 18, color: AppColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
