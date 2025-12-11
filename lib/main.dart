import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'src/core/di/injection_container.dart' as di;
import 'src/core/theme/app_theme.dart';
import 'src/presentation/bloc/app/app_bloc.dart';
import 'src/presentation/bloc/app/app_event.dart';
import 'src/presentation/bloc/app/app_state.dart';
import 'src/presentation/screens/onboarding/onboarding_screen.dart';
import 'src/presentation/screens/paywall/paywall_screen.dart';
import 'src/presentation/screens/main/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<AppBloc>()..add(const AppStarted()),
      child: const AppView(),
    );
  }
}

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: '/onboarding',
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

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listener: (context, state) {
        print(
          '🔴 AppState changed: ${state.status}, isAuthenticated: ${state.isAuthenticated}, justLoggedOut: ${state.justLoggedOut}',
        );

        // Handle navigation based on state changes
        if (state.justLoggedOut) {
          print('🔴 User just logged out, navigating to onboarding');
          _router.go('/onboarding');
          // Reset the logout flag after navigation
          context.read<AppBloc>().add(const AppLogoutHandled());
        } else if (state.status == AppStatus.unauthenticated) {
          print('🔴 User not authenticated, navigating to onboarding');
          _router.go('/onboarding');
        } else if (state.status == AppStatus.authenticated) {
          print('🔴 User authenticated, navigating to main');
          _router.go('/main');
        }

        print('🔴 Navigation handled');
      },
      child: MaterialApp.router(
        title: 'Subscription App',
        theme: AppTheme.lightTheme,
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
