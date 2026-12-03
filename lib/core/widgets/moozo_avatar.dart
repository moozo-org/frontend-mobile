import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'moozo_icon.dart';

/// Round avatar showing the person's initials, with an optional edit badge.
class MoozoAvatar extends StatelessWidget {
  const MoozoAvatar({
    super.key,
    required this.firstName,
    required this.lastName,
    this.size = 88,
    this.onEdit,
    this.editTooltip,
  });

  final String firstName;
  final String lastName;
  final double size;
  final VoidCallback? onEdit;
  final String? editTooltip;

  static String initials(String first, String last) => [first, last]
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .map((s) => s.characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final circle = Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.sand,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials(firstName, lastName),
        style: AppTextStyles.headlineLarge.copyWith(
          fontSize: size * 0.36,
          fontWeight: FontWeight.w700,
          color: AppColors.sandDark,
        ),
      ),
    );
    if (onEdit == null) return ExcludeSemantics(child: circle);
    return Stack(
      children: [
        ExcludeSemantics(child: circle),
        Positioned(
          right: 0,
          bottom: 0,
          child: Tooltip(
            message: editTooltip ?? '',
            child: GestureDetector(
              onTap: onEdit,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.textOnDark, width: 3),
                ),
                alignment: Alignment.center,
                child: const MoozoIcon(
                  MoozoIcons.edit,
                  size: 13,
                  color: AppColors.textOnDark,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
