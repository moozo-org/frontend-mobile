import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/l10n/l10n.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

void main() {
  runApp(const MoozoApp());
}

class MoozoApp extends StatefulWidget {
  const MoozoApp({super.key});

  @override
  State<MoozoApp> createState() => _MoozoAppState();
}

class _MoozoAppState extends State<MoozoApp> {
  final _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: _router,
    );
  }
}
