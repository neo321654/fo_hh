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
    _router = AppRouter.createRouter();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listener: (context, state) {
        log.info(
          'AppState changed: ${state.status}, isAuthenticated: ${state.isAuthenticated}, justLoggedOut: ${state.justLoggedOut}',
        );

        // Refresh router when app state changes to trigger redirect
        _router.refresh();
        log.info('Router refreshed');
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
