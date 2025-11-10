import 'package:clean_starter_demo/core/constants/app_routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth/presentation/screens/login_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/users/presentation/screens/user_list_screen.dart';
import '../di/providers.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authLocal = ref.read(authLocalSourceProvider);

  return GoRouter(
    initialLocation: AppRoutes.SPLASH,
    redirect: (context, state) async {
      final token = await authLocal.getToken();

      if (token != null && state.matchedLocation == AppRoutes.LOGIN) {
        return AppRoutes.USERS;
      }

      if (token == null &&
          (state.matchedLocation == AppRoutes.USERS ||
              state.matchedLocation == '/call')) {
        return AppRoutes.LOGIN;
      }

      return null; // no redirect
    },
    routes: [
      GoRoute(path: AppRoutes.SPLASH, builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppRoutes.LOGIN, builder: (_, __) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.USERS,
        builder: (_, __) => const UserListScreen(),
      ),
    ],
  );
});
