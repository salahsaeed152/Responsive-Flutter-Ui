import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:reckit_flutter_task/core/routes/routes_functions.dart';
import 'package:reckit_flutter_task/core/utils/riverpod_framework.dart';
import 'package:reckit_flutter_task/features/home/presentation/screens/home_screen.dart';
import 'package:universal_platform/universal_platform.dart';

import 'screens/route_error_screen/route_error_screen.dart';

part 'routes.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter goRouter(Ref ref) {
  final listenable = ValueNotifier<bool?>(null);

  final router = GoRouter(
    debugLogDiagnostics: true,
    restorationScopeId: 'router',
    navigatorKey: rootNavigatorKey,
    initialLocation: HomeScreen.path,
    routes: [
      GoRoute(
        path: HomeScreen.path,
        name: HomeScreen.path,
        builder: (context, state) => const HomeScreen(),
        pageBuilder: (context, state) => buildPageWithSlideTransition(
          child: const HomeScreen(),
          state: state,
        ),
      ),
    ],
    errorPageBuilder: (context, state) {
      return UniversalPlatform.isIOS
          ? CupertinoPage(
              key: state.pageKey,
              name: state.name,
              child: RouteErrorScreen(state.error),
            )
          : MaterialPage(
              key: state.pageKey,
              name: state.name,
              child: RouteErrorScreen(state.error),
            );
    },
    // redirect: (BuildContext context, GoRouterState state) {
    //   final authState = ref.read(authStateProvider);
    //   final routeAuthority = state.routeAuthority;
    //   final isLegitRoute = routeAuthority.contains(
    //     RouteAuthority.fromAuthState(authState),
    //   );
    //
    //   if (!isLegitRoute) {
    //     return switch (authState) {
    //       // If the user is authenticated but still on the login page or similar, send to home.
    //       Some() => HomeScreen.path,
    //       None() => WelcomeScreen.path,
    //     };
    //   }
    //
    //   // Return null (no redirecting) if the user is at or heading to a legit route.
    //   return null;
    // },
    refreshListenable: listenable,
    // errorBuilder: (_, state) => RouteErrorScreen(state.error),
  );

  ref.onDispose(() {
    listenable.dispose();
    router.dispose();
  });

  return router;
}
