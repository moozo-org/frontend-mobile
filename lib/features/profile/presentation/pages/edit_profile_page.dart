import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/moozo_avatar.dart';
import '../../../../core/widgets/moozo_button.dart';
import '../../../../core/widgets/moozo_page.dart';
import '../../../../core/widgets/moozo_square_button.dart';
import '../../../../core/widgets/moozo_text_field.dart';

typedef ProfileData = ({
  String firstName,
  String lastName,
  String email,
  String phone,
});

/// Screen 06 · Modifier le profil. UI only: the edited data goes to [onSave].
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({
    super.key,
    required this.initial,
    this.onSave,
    this.onCancel,
    this.onChangePhoto,
    this.loading = false,
  });

  final ProfileData initial;
  final ValueChanged<ProfileData>? onSave;
  final VoidCallback? onCancel;
  final VoidCallback? onChangePhoto;
  final bool loading;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final _firstName = TextEditingController(text: widget.initial.firstName);
  late final _lastName = TextEditingController(text: widget.initial.lastName);
  late final _email = TextEditingController(text: widget.initial.email);
  late final _phone = TextEditingController(text: widget.initial.phone);

  @override
  void initState() {
    super.initState();
    // Keep the avatar initials in step with the name fields.
    _firstName.addListener(() => setState(() {}));
    _lastName.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    for (final c in [_firstName, _lastName, _email, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSave?.call((
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? required(String? v) => Validators.required(l10n, v);

    return Form(
      key: _formKey,
      child: MoozoPage(
        content: [
          Row(
            children: [
              MoozoSquareButton.back(context, onPressed: widget.onCancel),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.profileEdit,
                  style: AppTextStyles.headlineSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Center(
            child: MoozoAvatar(
              firstName: _firstName.text,
              lastName: _lastName.text,
              onEdit: widget.onChangePhoto,
              editTooltip: l10n.profileChangePhoto,
            ),
          ),
          const SizedBox(height: 24),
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
            label: l10n.fieldPhone,
            controller: _phone,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.telephoneNumber],
          ),
        ],
        bottom: [
          Row(
            children: [
              Expanded(
                flex: 10,
                child: MoozoButton(
                  label: l10n.commonCancel,
                  variant: MoozoButtonVariant.secondary,
                  onPressed:
                      widget.onCancel ?? () => Navigator.maybePop(context),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 14, // 1 : 1.4 ratio from the design
                child: MoozoButton(
                  label: l10n.commonSave,
                  loading: widget.loading,
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
