import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tripnest/common/widgets/scaffold_with_nav_bar.dart';
import 'package:tripnest/features/auth/bloc/auth_bloc.dart';
import 'package:tripnest/features/auth/bloc/auth_state.dart';
import 'package:tripnest/features/auth/screens/login_screen.dart';
import 'package:tripnest/features/auth/screens/register_screen.dart';
import 'package:tripnest/features/home/screens/filter_screen.dart';
import 'package:tripnest/features/home/screens/home_screen.dart';
import 'package:tripnest/features/profile/screens/profile_screen.dart';
import 'package:tripnest/features/auth/screens/splash_screen.dart';

class AppRouter {
  final AuthBloc authBloc;
  final String initialLocation;

  AppRouter(this.authBloc, {this.initialLocation = '/'});

  late final GoRouter router = GoRouter(
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    initialLocation: initialLocation,
    redirect: (context, state) {
      final authState = authBloc.state;
      final loggedIn = authState is Authenticated;
      final goingToLoginOrRegisterOrSplash =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/register' ||
          state.matchedLocation == '/';

      if (loggedIn && goingToLoginOrRegisterOrSplash) {
        return '/home';
      }

      if (!loggedIn && !goingToLoginOrRegisterOrSplash) {
        return '/login';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/filter',
        name: 'filter',
        builder: (context, state) => const FilterScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <GoRoute>[
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (BuildContext context, GoRouterState state) =>
                    const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <GoRoute>[
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (BuildContext context, GoRouterState state) =>
                    const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
