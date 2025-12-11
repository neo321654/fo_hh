import 'package:flutter_bloc/flutter_bloc.dart';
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
    } catch (e) {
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
    print('🔴 AppBloc: _onLogout called');
    print(
      '🔴 Current state before logout: ${state.status}, hasSubscription: ${state.subscription != null}',
    );

    try {
      // Clear subscription from local storage
      print('🔴 Getting ClearSubscription use case...');
      final clearSubscription = sl<ClearSubscription>();
      print('🔴 Calling clearSubscription...');
      await clearSubscription();
      print('🔴 Subscription cleared successfully');

      print('🔴 Emitting unauthenticated state...');
      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          subscription: null,
          hasCompletedOnboarding: false,
          justLoggedOut: true,
        ),
      );
      print('🔴 New state emitted: ${state.status}');
    } catch (e) {
      print('🔴 Error during logout: $e');
      // Even if clearing fails, still logout from UI
      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          subscription: null,
          hasCompletedOnboarding: false,
          justLoggedOut: true,
        ),
      );
      print('🔴 Fallback state emitted after error');
    }
  }

  void _onLogoutHandled(AppLogoutHandled event, Emitter<AppState> emit) {
    print('🔴 AppBloc: Logout handled, resetting justLoggedOut flag');
    emit(state.copyWith(justLoggedOut: false));
  }
}
