import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';

/// Route paths, so screens never hard-code a string.
abstract final class AppRoutes {
  static const login = '/login';

  const AppRoutes._();
}

GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(path: AppRoutes.login, builder: (context, _) => const LoginPage()),
  ],
);
