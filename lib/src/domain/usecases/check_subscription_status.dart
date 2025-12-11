import '../entities/subscription.dart';
import '../repositories/subscription_repository.dart';

class CheckSubscriptionStatus {
  final SubscriptionRepository repository;

  CheckSubscriptionStatus(this.repository);

  Future<SubscriptionStatusResult> call() async {
    try {
      final subscription = await repository.getSubscription();

      if (subscription == null) {
        return const SubscriptionStatusResult(
          hasSubscription: false,
          shouldShowOnboarding: true,
        );
      }

      if (subscription.isActive) {
        return SubscriptionStatusResult(
          hasSubscription: true,
          shouldShowOnboarding: false,
          subscription: subscription,
        );
      }

      // Subscription exists but is not active
      return SubscriptionStatusResult(
        hasSubscription: false,
        shouldShowOnboarding: true,
        subscription: subscription,
      );
    } catch (e) {
      // On error, default to showing onboarding
      return const SubscriptionStatusResult(
        hasSubscription: false,
        shouldShowOnboarding: true,
      );
    }
  }
}

class SubscriptionStatusResult {
  final bool hasSubscription;
  final bool shouldShowOnboarding;
  final Subscription? subscription;

  const SubscriptionStatusResult({
    required this.hasSubscription,
    required this.shouldShowOnboarding,
    this.subscription,
  });
}
