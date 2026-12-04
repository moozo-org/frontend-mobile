import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/auth/presentation/pages/verify_account_page.dart';
import '../../features/profile/presentation/pages/edit_profile_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../l10n/l10n.dart';

/// Route paths, so screens never hard-code a string.
abstract final class AppRoutes {
  static const login = '/login';
  static const signUp = '/sign-up';
  static const verify = '/verify';
  static const forgotPassword = '/forgot-password';
  static const profile = '/profile';
  static const editProfile = '/profile/edit';

  const AppRoutes._();
}

// DEMO until the auth API is wired in: the screens chain together without a
// backend so the UI can be tried on a phone. Replace with real session data.
const ProfileData _demoUser = (
  firstName: 'Grégoire',
  lastName: 'Vaillant',
  email: 'gregoire@email.com',
  phone: '+33 6 12 34 56 78',
);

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
        onSubmit: (_, _) => context.go(AppRoutes.profile),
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
    GoRoute(
      path: AppRoutes.verify,
      builder: (context, state) => VerifyAccountPage(
        destination: maskEmail(state.uri.queryParameters['to'] ?? ''),
        onSubmit: (_) => context.go(AppRoutes.profile),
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
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, _) => ProfilePage(
        firstName: _demoUser.firstName,
        lastName: _demoUser.lastName,
        email: _demoUser.email,
        onEditProfile: () => context.push(AppRoutes.editProfile),
        onLogOut: () => context.go(AppRoutes.login),
      ),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (context, _) => EditProfilePage(
            initial: _demoUser,
            onSave: (_) => context.pop(),
            onCancel: () => context.pop(),
          ),
        ),
      ],
    ),
  ],
);
