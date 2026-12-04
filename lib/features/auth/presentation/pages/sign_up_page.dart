import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/moozo_button.dart';
import '../../../../core/widgets/moozo_checkbox_field.dart';
import '../../../../core/widgets/moozo_page.dart';
import '../../../../core/widgets/moozo_square_button.dart';
import '../../../../core/widgets/moozo_text_field.dart';
import '../../../../core/widgets/moozo_text_link.dart';

typedef SignUpData = ({
  String firstName,
  String lastName,
  String email,
  String password,
});

/// Screen 01 · Inscription. UI only: valid data goes to [onSubmit].
class SignUpPage extends StatefulWidget {
  const SignUpPage({
    super.key,
    this.onSubmit,
    this.onLogIn,
    this.onOpenTerms,
    this.loading = false,
  });

  final ValueChanged<SignUpData>? onSubmit;
  final VoidCallback? onLogIn;
  final VoidCallback? onOpenTerms;
  final bool loading;

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    for (final c in [_firstName, _lastName, _email, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    TextInput.finishAutofillContext();
    widget.onSubmit?.call((
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? required(String? v) => Validators.required(l10n, v);
    // Split the sentence around the link so translators keep one message.
    final terms = l10n.signUpTerms('\u0000').split('\u0000');

    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: MoozoPage(
          content: [
            Align(
              alignment: Alignment.centerLeft,
              child: MoozoSquareButton.back(context),
            ),
            const SizedBox(height: 22),
            Text(l10n.signUpTitle, style: AppTextStyles.headlineLarge),
            const SizedBox(height: 5),
            Text(l10n.signUpSubtitle, style: AppTextStyles.bodyMedium),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: MoozoTextField(
                    label: l10n.fieldFirstName,
                    controller: _firstName,
                    validator: required,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.givenName],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MoozoTextField(
                    label: l10n.fieldLastName,
                    controller: _lastName,
                    validator: required,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.familyName],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            MoozoTextField(
              label: l10n.fieldEmail,
              controller: _email,
              validator: (v) => Validators.email(l10n, v),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
            ),
            const SizedBox(height: 13),
            MoozoTextField(
              label: l10n.fieldPassword,
              controller: _password,
              hint: l10n.signUpPasswordHint,
              validator: (v) => Validators.newPassword(l10n, v),
              obscure: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.newPassword],
            ),
            const SizedBox(height: 13),
            MoozoCheckboxField(
              validator: (v) => v == true ? null : l10n.validationTerms,
              label: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: terms.first),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: GestureDetector(
                        onTap: widget.onOpenTerms,
                        child: Text(
                          l10n.signUpTermsLink,
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    TextSpan(text: terms.last),
                  ],
                ),
              ),
            ),
          ],
          bottom: [
            MoozoButton(
              label: l10n.signUpSubmit,
              loading: widget.loading,
              onPressed: _submit,
            ),
            const SizedBox(height: 10),
            Center(
              child: MoozoTextLink(
                lead: l10n.signUpHasAccount,
                action: l10n.signUpLogInLink,
                onTap: widget.onLogIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
