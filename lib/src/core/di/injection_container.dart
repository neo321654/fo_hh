import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/subscription_local_datasource.dart';
import '../../data/repositories/subscription_repository_impl.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../../domain/usecases/check_subscription_status.dart';
import '../../domain/usecases/load_subscription.dart';
import '../../domain/usecases/purchase_subscription.dart';
import '../../domain/usecases/clear_subscription.dart';
import '../../presentation/bloc/app/app_bloc.dart';
import '../../presentation/bloc/onboarding/onboarding_bloc.dart';
import '../../presentation/bloc/paywall/paywall_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Data sources
  sl.registerLazySingleton<SubscriptionLocalDataSource>(
    () => SubscriptionLocalDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<SubscriptionRepository>(
    () => SubscriptionRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => CheckSubscriptionStatus(sl()));
  sl.registerLazySingleton(() => LoadSubscription(sl()));
  sl.registerLazySingleton(() => PurchaseSubscription(sl()));
  sl.registerLazySingleton(() => ClearSubscription(sl()));

  // BLoC
  sl.registerFactory(() => AppBloc(sl(), sl()));
  sl.registerFactory(() => OnboardingBloc());
  sl.registerFactory(() => PaywallBloc(sl()));
}
