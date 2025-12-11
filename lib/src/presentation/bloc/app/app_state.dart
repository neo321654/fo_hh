import 'package:equatable/equatable.dart';
import '../../../domain/entities/subscription.dart';

enum AppStatus { initial, loading, authenticated, unauthenticated }

class AppState extends Equatable {
  final AppStatus status;
  final Subscription? subscription;
  final bool hasCompletedOnboarding;
  final String? error;
  final bool justLoggedOut;

  const AppState({
    this.status = AppStatus.initial,
    this.subscription,
    this.hasCompletedOnboarding = false,
    this.error,
    this.justLoggedOut = false,
  });

  bool get isAuthenticated => subscription != null && subscription!.isActive;

  @override
  List<Object?> get props => [
    status,
    subscription,
    hasCompletedOnboarding,
    error,
    justLoggedOut,
  ];

  AppState copyWith({
    AppStatus? status,
    Subscription? subscription,
    bool? hasCompletedOnboarding,
    String? error,
    bool? justLoggedOut,
    bool clearSubscription = false,
  }) {
    return AppState(
      status: status ?? this.status,
      subscription: clearSubscription
          ? null
          : (subscription ?? this.subscription),
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      error: error ?? this.error,
      justLoggedOut: justLoggedOut ?? this.justLoggedOut,
    );
  }
}
