import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'src/core/di/injection_container.dart' as di;
import 'src/core/router/app_router.dart';
import 'src/core/theme/app_theme.dart';
import 'src/core/utils/logger.dart';
import 'src/presentation/bloc/app/app_bloc.dart';
import 'src/presentation/bloc/app/app_event.dart';
import 'src/presentation/bloc/app/app_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLogger();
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

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listener: (context, state) {
        log.info(
          'AppState changed: ${state.status}, isAuthenticated: ${state.isAuthenticated}, justLoggedOut: ${state.justLoggedOut}',
        );

        // Handle navigation based on state changes
        if (state.justLoggedOut) {
          log.info('User just logged out, navigating to onboarding');
          context.go('/onboarding');
          // Reset the logout flag after navigation
          context.read<AppBloc>().add(const AppLogoutHandled());
        } else if (state.status == AppStatus.unauthenticated) {
          log.info('User not authenticated, navigating to onboarding');
          context.go('/onboarding');
        } else if (state.status == AppStatus.authenticated) {
          log.info('User authenticated, navigating to main');
          context.go('/main');
        }

        log.info('Navigation handled');
      },
      child: MaterialApp.router(
        title: 'Subscription App',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
