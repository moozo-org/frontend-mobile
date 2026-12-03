import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/widgets/moozo_avatar.dart';
import '../../../../core/widgets/moozo_icon.dart';
import '../../../../core/widgets/moozo_list_row.dart';
import '../../../../core/widgets/moozo_page.dart';
import '../../../../core/widgets/moozo_square_button.dart';

/// Screen 05 · Profil.
class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.onSettings,
    this.onEditProfile,
    this.onPaymentMethods,
    this.onMyEvents,
    this.onLogOut,
    this.onDeleteAccount,
  });

  final String firstName;
  final String lastName;
  final String email;
  final VoidCallback? onSettings;
  final VoidCallback? onEditProfile;
  final VoidCallback? onPaymentMethods;
  final VoidCallback? onMyEvents;
  final VoidCallback? onLogOut;
  final VoidCallback? onDeleteAccount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MoozoPage(
      content: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.profileTitle,
                style: AppTextStyles.headlineMedium,
              ),
            ),
            MoozoSquareButton(
              icon: MoozoIcons.settings,
              tooltip: l10n.commonSettings,
              onPressed: onSettings,
              size: 36,
            ),
          ],
        ),
        const SizedBox(height: 26),
        Center(
          child: MoozoAvatar(firstName: firstName, lastName: lastName),
        ),
        const SizedBox(height: 8),
        Text(
          '$firstName $lastName',
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          email,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: 22),
        for (final (i, row) in [
          MoozoListRow(
            title: l10n.profileEdit,
            icon: MoozoIcons.user,
            onTap: onEditProfile,
          ),
          MoozoListRow(
            title: l10n.profilePaymentMethods,
            icon: MoozoIcons.card,
            tone: MoozoTone.butter,
            onTap: onPaymentMethods,
          ),
          MoozoListRow(
            title: l10n.profileMyEvents,
            icon: MoozoIcons.event,
            tone: MoozoTone.sage,
            onTap: onMyEvents,
          ),
          MoozoListRow(
            title: l10n.profileLogOut,
            icon: MoozoIcons.logout,
            tone: MoozoTone.stone,
            chevron: false,
            onTap: onLogOut,
          ),
        ].indexed) ...[if (i > 0) const SizedBox(height: 10), row],
      ],
      bottom: [
        Center(
          child: InkWell(
            onTap: onDeleteAccount,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Text(
                l10n.profileDeleteAccount,
                style: AppTextStyles.link.copyWith(
                  fontSize: 13,
                  color: AppColors.terracotta,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
