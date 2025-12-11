import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/paywall/paywall_screen.dart';
import '../../presentation/screens/main/main_screen.dart';
import '../../presentation/bloc/app/app_bloc.dart';
import '../../presentation/bloc/app/app_state.dart';
import '../../presentation/bloc/app/app_event.dart';
import '../utils/logger.dart';

class AppRouter {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/onboarding',
      redirect: (context, state) {
        try {
          final appBloc = context.read<AppBloc>();
          final appState = appBloc.state;
          final location = state.uri.toString();

          log.info(
            'Router redirect: location=$location, appStatus=${appState.status}, isAuthenticated=${appState.isAuthenticated}, justLoggedOut=${appState.justLoggedOut}',
          );

          // If app is still loading, stay on current route
          if (appState.status == AppStatus.loading) {
            log.info('App is loading, staying on current route');
            return null;
          }

          // Handle logout navigation
          if (appState.justLoggedOut) {
            log.info('User just logged out, redirecting to onboarding');
            // Reset the logout flag after navigation
            appBloc.add(const AppLogoutHandled());
            return '/onboarding';
          }

          // If user is authenticated, redirect to main screen
          if (appState.isAuthenticated && location != '/main') {
            log.info('User authenticated, redirecting to main');
            return '/main';
          }

          // If user is not authenticated and not on onboarding/paywall, redirect to onboarding
          if (!appState.isAuthenticated &&
              location != '/onboarding' &&
              location != '/paywall') {
            log.info('User not authenticated, redirecting to onboarding');
            return '/onboarding';
          }

          log.info('No redirect needed');
          return null;
        } catch (e) {
          log.severe('Error in router redirect: $e');
          return '/onboarding';
        }
      },
      routes: [
        GoRoute(
          path: '/onboarding',
          name: 'onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/paywall',
          name: 'paywall',
          builder: (context, state) => const PaywallScreen(),
        ),
        GoRoute(
          path: '/main',
          name: 'main',
          builder: (context, state) => const MainScreen(),
        ),
      ],
      errorBuilder: (context, state) =>
          Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
    );
  }
}
