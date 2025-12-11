import 'package:equatable/equatable.dart';
import '../../../domain/entities/subscription.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

class AppStarted extends AppEvent {
  const AppStarted();
}

class AppSubscriptionChanged extends AppEvent {
  final Subscription subscription;

  const AppSubscriptionChanged(this.subscription);

  @override
  List<Object?> get props => [subscription];
}

class AppOnboardingCompleted extends AppEvent {
  const AppOnboardingCompleted();
}

class AppLogout extends AppEvent {
  const AppLogout();
}

class AppLogoutHandled extends AppEvent {
  const AppLogoutHandled();
}
