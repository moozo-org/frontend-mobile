import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/l10n/l10n.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const MoozoApp());
}

class MoozoApp extends StatelessWidget {
  const MoozoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const _Placeholder(),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [const Text('Moozo'), Text(context.l10n.appTagline)],
        ),
      ),
    );
  }
}
