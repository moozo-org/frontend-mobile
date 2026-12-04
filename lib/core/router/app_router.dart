import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';

/// Route paths, so screens never hard-code a string.
abstract final class AppRoutes {
  static const login = '/login';
  static const signUp = '/sign-up';

  const AppRoutes._();
}

GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, _) =>
          LoginPage(onSignUp: () => context.push(AppRoutes.signUp)),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, _) =>
          SignUpPage(onLogIn: () => context.go(AppRoutes.login)),
    ),
  ],
);
