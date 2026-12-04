import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/auth/presentation/pages/verify_account_page.dart';
import '../l10n/l10n.dart';

/// Route paths, so screens never hard-code a string.
abstract final class AppRoutes {
  static const login = '/login';
  static const signUp = '/sign-up';
  static const verify = '/verify';
  static const forgotPassword = '/forgot-password';

  const AppRoutes._();
}

/// "gregoire@email.com" → "g•••@email.com", for display only.
String maskEmail(String email) {
  final at = email.indexOf('@');
  if (at < 1) return email;
  return '${email[0]}•••${email.substring(at)}';
}

GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, _) => LoginPage(
        onForgotPassword: () => context.push(AppRoutes.forgotPassword),
        onSignUp: () => context.push(AppRoutes.signUp),
      ),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, _) => SignUpPage(
        onSubmit: (d) => context.push(
          Uri(
            path: AppRoutes.verify,
            queryParameters: {'to': d.email},
          ).toString(),
        ),
        onLogIn: () => context.go(AppRoutes.login),
      ),
    ),
    // DEMO until the auth API is wired in: a verified account goes back to
    // login. Replace with the real session flow.
    GoRoute(
      path: AppRoutes.verify,
      builder: (context, state) => VerifyAccountPage(
        destination: maskEmail(state.uri.queryParameters['to'] ?? ''),
        onSubmit: (_) => context.go(AppRoutes.login),
      ),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      builder: (context, _) => ForgotPasswordPage(
        onSubmit: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.forgotPasswordSent)),
          );
          context.pop();
        },
        onBackToLogin: () => context.pop(),
      ),
    ),
  ],
);
