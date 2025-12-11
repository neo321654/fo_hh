import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/logger.dart';
import '../../../domain/usecases/check_subscription_status.dart';
import '../../../domain/usecases/load_subscription.dart';
import '../../../domain/usecases/clear_subscription.dart';
import '../../../core/di/injection_container.dart';
import 'app_event.dart';
import 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final CheckSubscriptionStatus checkSubscriptionStatus;
  final LoadSubscription loadSubscription;

  AppBloc(this.checkSubscriptionStatus, this.loadSubscription)
    : super(const AppState()) {
    on<AppStarted>(_onAppStarted);
    on<AppSubscriptionChanged>(_onSubscriptionChanged);
    on<AppOnboardingCompleted>(_onOnboardingCompleted);
    on<AppLogout>(_onLogout);
    on<AppLogoutHandled>(_onLogoutHandled);
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AppState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));

    try {
      final result = await checkSubscriptionStatus();

      if (result.hasSubscription && result.subscription != null) {
        emit(
          state.copyWith(
            status: AppStatus.authenticated,
            subscription: result.subscription,
            hasCompletedOnboarding: true,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: AppStatus.unauthenticated,
            hasCompletedOnboarding: false,
          ),
        );
      }
    } catch (e, s) {
      log.severe('Error on AppStarted', e, s);
      emit(
        state.copyWith(status: AppStatus.unauthenticated, error: e.toString()),
      );
    }
  }

  Future<void> _onSubscriptionChanged(
    AppSubscriptionChanged event,
    Emitter<AppState> emit,
  ) async {
    emit(
      state.copyWith(
        status: AppStatus.authenticated,
        subscription: event.subscription,
        hasCompletedOnboarding: true,
      ),
    );
  }

  Future<void> _onOnboardingCompleted(
    AppOnboardingCompleted event,
    Emitter<AppState> emit,
  ) async {
    emit(state.copyWith(hasCompletedOnboarding: true));
  }

  Future<void> _onLogout(AppLogout event, Emitter<AppState> emit) async {
    log.info('Logout called');
    log.info(
      'Current state before logout: ${state.status}, hasSubscription: ${state.subscription != null}',
    );

    try {
      // Clear subscription from local storage
      log.info('Getting ClearSubscription use case...');
      final clearSubscription = sl<ClearSubscription>();
      log.info('Calling clearSubscription...');
      await clearSubscription();
      log.info('Subscription cleared successfully');

      log.info('Emitting unauthenticated state...');
      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          hasCompletedOnboarding: false,
          justLoggedOut: true,
          clearSubscription: true,
        ),
      );
      log.info('New state emitted: ${state.status}');
    } catch (e, s) {
      log.severe('Error during logout', e, s);
      // Even if clearing fails, still logout from UI
      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          hasCompletedOnboarding: false,
          justLoggedOut: true,
          clearSubscription: true,
        ),
      );
      log.info('Fallback state emitted after error');
    }
  }

  void _onLogoutHandled(AppLogoutHandled event, Emitter<AppState> emit) {
    log.info('Logout handled, resetting justLoggedOut flag');
    emit(state.copyWith(justLoggedOut: false));
  }
}
