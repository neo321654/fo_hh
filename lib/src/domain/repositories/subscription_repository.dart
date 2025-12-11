import '../entities/subscription.dart';

abstract class SubscriptionRepository {
  /// Get current subscription from local storage
  Future<Subscription?> getSubscription();

  /// Save subscription to local storage
  Future<void> saveSubscription(Subscription subscription);

  /// Clear subscription from local storage
  Future<void> clearSubscription();

  /// Check if user has active subscription
  Future<bool> hasActiveSubscription();
}
