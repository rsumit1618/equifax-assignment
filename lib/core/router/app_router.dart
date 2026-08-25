import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/constants/route_paths.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/auth_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/login/login_page.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/registration/registration_container_screen.dart';
import 'package:equifax_assignment/features/dashboard/presentation/screens/dashboard_container_screen.dart';

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AuthState>(
      authControllerProvider,
      (previous, next) => notifyListeners(),
    );
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) => RouterNotifier(ref));

final goRouterProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: RoutePaths.login,
    refreshListenable: notifier,
    redirect: (BuildContext context, GoRouterState state) {
      final authState = ref.read(authControllerProvider);
      final isLoggedIn = authState.isLoggedIn;
      final isLoggingIn = state.matchedLocation == RoutePaths.login;
      final isRegistering = state.matchedLocation == RoutePaths.registrationContainer;

      if (!isLoggedIn) {
        if (!isLoggingIn && !isRegistering) {
          return RoutePaths.login;
        }
        return null;
      }

      if (isLoggedIn && (isLoggingIn || isRegistering)) {
        return RoutePaths.dashboard;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RoutePaths.registrationContainer,
        builder: (context, state) => const RegistrationContainerScreen(),
      ),
      GoRoute(
        path: RoutePaths.dashboard,
        builder: (context, state) => const DashboardContainerScreen(),
      ),
    ],
  );
});
