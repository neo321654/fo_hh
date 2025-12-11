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
    try {
      // Clear subscription from local storage
      final clearSubscription = sl<ClearSubscription>();
      await clearSubscription();

      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          subscription: null,
          hasCompletedOnboarding: false,
        ),
      );
    } catch (e) {
      // Even if clearing fails, still logout from UI
      emit(
        state.copyWith(
          status: AppStatus.unauthenticated,
          subscription: null,
          hasCompletedOnboarding: false,
        ),
      );
    }
  }
}
