import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/moozo_button.dart';
import '../../../../core/widgets/moozo_logo.dart';
import '../../../../core/widgets/moozo_or_divider.dart';
import '../../../../core/widgets/moozo_page.dart';
import '../../../../core/widgets/moozo_text_field.dart';
import '../../../../core/widgets/moozo_text_link.dart';

/// Screen 03 · Connexion.
///
/// UI only: the page validates the form and hands the values to [onSubmit].
/// The auth logic (API call, errors, navigation) is wired in by the caller.
class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    this.onSubmit,
    this.onForgotPassword,
    this.onSignUp,
    this.loading = false,
  });

  final void Function(String identifier, String password)? onSubmit;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onSignUp;
  final bool loading;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifier = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  /// Dev shortcut to reach the next screens without typing credentials:
  /// `flutter run --dart-define=SKIP_LOGIN_VALIDATION=true` (debug only).
  static const _skipLogin =
      kDebugMode && bool.fromEnvironment('SKIP_LOGIN_VALIDATION');

  void _submit() {
    if (!_skipLogin && !_formKey.currentState!.validate()) return;
    TextInput.finishAutofillContext();
    widget.onSubmit?.call(_identifier.text.trim(), _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? required(String? v) => Validators.required(l10n, v);

    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: MoozoPage(
          content: [
            const SizedBox(height: 10),
            const Align(alignment: Alignment.centerLeft, child: MoozoLogo()),
            const SizedBox(height: 44),
            Text(
              l10n.loginTitle,
              style: AppTextStyles.displayMedium.copyWith(letterSpacing: 0),
            ),
            const SizedBox(height: 6),
            Text(l10n.loginSubtitle, style: AppTextStyles.bodyMedium),
            const SizedBox(height: 26),
            MoozoTextField(
              label: l10n.fieldEmailOrPhone,
              controller: _identifier,
              validator: required,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [
                AutofillHints.username,
                AutofillHints.email,
              ],
            ),
            const SizedBox(height: 14),
            MoozoTextField(
              label: l10n.fieldPassword,
              controller: _password,
              validator: required,
              obscure: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => _submit(),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: MoozoTextLink(
                action: l10n.loginForgotPassword,
                onTap: widget.onForgotPassword,
              ),
            ),
          ],
          bottom: [
            MoozoButton(
              label: l10n.loginSubmit,
              loading: widget.loading,
              onPressed: _submit,
            ),
            const SizedBox(height: 18),
            MoozoOrDivider(l10n.commonOr),
            const SizedBox(height: 12),
            Center(
              child: MoozoTextLink(
                lead: l10n.loginNoAccount,
                action: l10n.loginSignUpLink,
                onTap: widget.onSignUp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
