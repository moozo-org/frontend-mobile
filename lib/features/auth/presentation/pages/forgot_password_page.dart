import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/moozo_badge_icon.dart';
import '../../../../core/widgets/moozo_button.dart';
import '../../../../core/widgets/moozo_icon.dart';
import '../../../../core/widgets/moozo_page.dart';
import '../../../../core/widgets/moozo_square_button.dart';
import '../../../../core/widgets/moozo_text_field.dart';
import '../../../../core/widgets/moozo_text_link.dart';

/// Screen 04 · Mot de passe oublié. UI only: the identifier goes to [onSubmit].
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({
    super.key,
    this.onSubmit,
    this.onBackToLogin,
    this.loading = false,
  });

  final ValueChanged<String>? onSubmit;
  final VoidCallback? onBackToLogin;
  final bool loading;

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifier = TextEditingController();

  @override
  void dispose() {
    _identifier.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSubmit?.call(_identifier.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Form(
      key: _formKey,
      child: MoozoPage(
        content: [
          Align(
            alignment: Alignment.centerLeft,
            child: MoozoSquareButton.back(context),
          ),
          const SizedBox(height: 26),
          const Align(
            alignment: Alignment.centerLeft,
            child: MoozoBadgeIcon(
              icon: MoozoIcons.key,
              background: AppColors.butter,
              foreground: AppColors.butterDark,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.forgotPasswordTitle,
            style: AppTextStyles.headlineLarge.copyWith(fontSize: 26),
          ),
          const SizedBox(height: 6),
          Text(l10n.forgotPasswordSubtitle, style: AppTextStyles.bodyMedium),
          const SizedBox(height: 26),
          MoozoTextField(
            label: l10n.fieldEmailOrPhone,
            controller: _identifier,
            validator: (v) => Validators.required(l10n, v),
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.send,
            autofillHints: const [AutofillHints.email],
            onSubmitted: (_) => _submit(),
          ),
        ],
        bottom: [
          MoozoButton(
            label: l10n.forgotPasswordSubmit,
            loading: widget.loading,
            onPressed: _submit,
          ),
          const SizedBox(height: 10),
          Center(
            child: MoozoTextLink(
              lead: l10n.forgotPasswordBackLead,
              action: l10n.forgotPasswordBackLink,
              onTap: widget.onBackToLogin,
            ),
          ),
        ],
      ),
    );
  }
}
