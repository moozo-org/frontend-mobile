import 'package:flutter/widgets.dart';

import '../constants/app_constants.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

/// The "moozo." wordmark.
class MoozoLogo extends StatelessWidget {
  const MoozoLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppConstants.appName,
      child: ExcludeSemantics(
        child: Text.rich(
          TextSpan(
            text: AppConstants.appName.toLowerCase(),
            children: const [
              TextSpan(
                text: '.',
                style: TextStyle(color: AppColors.terracotta),
              ),
            ],
          ),
          style: AppTextStyles.logo,
        ),
      ),
    );
  }
}
