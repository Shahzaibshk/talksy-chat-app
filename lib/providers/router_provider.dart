import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/providers/core/shared_preferences_provider.dart';
import 'package:talksy/providers/user_provider.dart';
import 'package:talksy/repositories/user_repository.dart';
import 'package:talksy/screens/auth/login_screen.dart';
import 'package:talksy/screens/auth/sign_up_screen.dart';
import 'package:talksy/screens/splash_screen.dart';
import 'package:talksy/screens/tabs_view/home_tab.dart';
import 'package:talksy/screens/tabs_view/profile_tab.dart';
import 'package:talksy/screens/tabs_view/tabs_view.dart';
import 'package:talksy/utils/logging_extensions.dart';

final routerProvider = Provider<RouterProvider>((ref) {
  return RouterProvider(ref);
});

class RouterProvider {
  final navigatorKey = GlobalKey<NavigatorState>();
  late GoRouter router;
  final Ref ref;

  RouterProvider(this.ref) {
    router = GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: SplashScreen.routeLocation,
      routes: [
        GoRoute(
          path: SplashScreen.routeLocation,
          name: SplashScreen.routeName,
          builder: (context, state) {
            return SplashScreen();
          },
        ),
        GoRoute(
          path: LoginScreen.routeLocation,
          name: LoginScreen.routeName,
          builder: (context, state) {
            return const LoginScreen();
          },
          routes: [
            GoRoute(
              path: SignUpScreen.routeLocation,
              name: SignUpScreen.routeName,
              builder: (context, state) {
                return const SignUpScreen();
              },
            ),
          ],
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return TabsView(statefulNavigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: HomeTab.routeLocation,
                  name: HomeTab.routeName,
                  builder: (context, state) {
                    return HomeTab();
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: ProfileTab.routeLocation,
                  name: ProfileTab.routeName,
                  builder: (context, state) {
                    return ProfileTab();
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // Initial navigation based on auth status
  Future<void> navigateBasedAuthStatus() async {
    final savedUser = await ref.read(userRepositoryProvider).getCurrentUser();
    // Not Logged In
    if (savedUser == null) {
      router.goNamed(LoginScreen.routeName);
      return;
    }
    ref.read(appUserProvider.notifier).setUser(savedUser);
    // Save user to local storage
    ref.read(sharedPreferencesProvider).saveUser(savedUser);

    // ref.read(appUserProvider.notifier).setUser(savedUser);

    'User is logged in: ${savedUser.email}'.log(
      'RouterProvider->navigateBasedAuthStatus',
    );

    router.goNamed(HomeTab.routeName);
  }
}
