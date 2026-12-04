import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'moozo_icon.dart';

enum MoozoTone {
  sand(Color(0xFFEFE4D0), AppColors.sandDark),
  butter(AppColors.butter, AppColors.butterDark),
  sage(AppColors.sageLight, AppColors.sageDark),
  stone(AppColors.stone, AppColors.textLabel);

  const MoozoTone(this.background, this.foreground);

  final Color background;
  final Color foreground;
}

/// Tappable row with a tinted icon tile, title, optional subtitle and chevron.
class MoozoListRow extends StatelessWidget {
  const MoozoListRow({
    super.key,
    required this.title,
    required this.icon,
    this.tone = MoozoTone.sand,
    this.subtitle,
    this.trailingText,
    this.chevron = true,
    this.onTap,
  });

  final String title;
  final MoozoIcons icon;
  final MoozoTone tone;
  final String? subtitle;
  final String? trailingText;
  final bool chevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.field,
      borderRadius: BorderRadius.circular(15),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: tone.background,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: MoozoIcon(icon, size: 18, color: tone.foreground),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.input.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySmall.copyWith(fontSize: 12),
                      ),
                  ],
                ),
              ),
              if (trailingText != null)
                Text(
                  trailingText!,
                  style: AppTextStyles.link.copyWith(
                    color: AppColors.textLabel,
                  ),
                ),
              if (chevron) ...[
                const SizedBox(width: 8),
                const MoozoIcon(
                  MoozoIcons.chevronRight,
                  size: 16,
                  color: AppColors.terracotta,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
