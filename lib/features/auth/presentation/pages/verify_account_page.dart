import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/widgets/moozo_badge_icon.dart';
import '../../../../core/widgets/moozo_button.dart';
import '../../../../core/widgets/moozo_code_input.dart';
import '../../../../core/widgets/moozo_icon.dart';
import '../../../../core/widgets/moozo_page.dart';
import '../../../../core/widgets/moozo_square_button.dart';

/// Screen 02 · Vérification du compte.
///
/// [destination] is where the code went, already masked for display. The
/// resend link unlocks after [resendDelay] (the API sends one code a minute).
class VerifyAccountPage extends StatefulWidget {
  const VerifyAccountPage({
    super.key,
    required this.destination,
    this.onSubmit,
    this.onResend,
    this.loading = false,
    this.resendDelay = const Duration(seconds: 60),
  });

  final String destination;
  final ValueChanged<String>? onSubmit;
  final VoidCallback? onResend;
  final bool loading;
  final Duration resendDelay;

  @override
  State<VerifyAccountPage> createState() => _VerifyAccountPageState();
}

class _VerifyAccountPageState extends State<VerifyAccountPage> {
  static const _length = 6;
  String _code = '';
  late int _secondsLeft;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    _secondsLeft = widget.resendDelay.inSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() => _secondsLeft--);
      if (_secondsLeft <= 0) t.cancel();
    });
  }

  void _resend() {
    widget.onResend?.call();
    setState(_startCountdown);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final subtitle = l10n.verifySubtitle('\u0000').split('\u0000');
    final bold = AppTextStyles.bodyMedium.copyWith(
      color: AppColors.textPrimary,
      fontWeight: FontWeight.w700,
    );
    final time =
        '${_secondsLeft ~/ 60}:${(_secondsLeft % 60).toString().padLeft(2, '0')}';

    return MoozoPage(
      content: [
        Align(
          alignment: Alignment.centerLeft,
          child: MoozoSquareButton.back(context),
        ),
        const SizedBox(height: 26),
        const Align(
          alignment: Alignment.centerLeft,
          child: MoozoBadgeIcon(
            icon: MoozoIcons.mail,
            background: AppColors.sand,
            foreground: AppColors.sandDark,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l10n.verifyTitle,
          style: AppTextStyles.headlineLarge.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 5),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: subtitle.first),
              TextSpan(text: widget.destination, style: bold),
              TextSpan(text: subtitle.last),
            ],
          ),
          style: AppTextStyles.bodyMedium,
        ),
        const SizedBox(height: 26),
        MoozoCodeInput(
          length: _length,
          semanticLabel: l10n.verifyCodeLabel,
          onChanged: (v) => setState(() => _code = v),
          onCompleted: widget.onSubmit,
        ),
        const SizedBox(height: 22),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${l10n.verifyCodeNotReceived} '),
              if (_secondsLeft > 0)
                TextSpan(text: l10n.verifyResendIn(time))
              else
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: GestureDetector(
                    onTap: _resend,
                    child: Text(
                      l10n.verifyResend,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          style: AppTextStyles.bodySmall,
        ),
      ],
      bottom: [
        MoozoButton(
          label: l10n.verifySubmit,
          loading: widget.loading,
          onPressed: _code.length == _length
              ? () => widget.onSubmit?.call(_code)
              : null,
        ),
      ],
    );
  }
}
