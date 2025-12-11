import '../entities/subscription.dart';
import '../repositories/subscription_repository.dart';

class PurchaseSubscription {
  final SubscriptionRepository repository;

  PurchaseSubscription(this.repository);

  Future<PurchaseResult> call(SubscriptionType type) async {
    try {
      // Simulate purchase delay
      await Future.delayed(const Duration(seconds: 2));

      // Create new subscription
      final subscription = Subscription(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: type,
        purchaseDate: DateTime.now(),
        isActive: true,
        price: type.price,
      );

      // Save to local storage
      await repository.saveSubscription(subscription);

      return PurchaseResult(success: true, subscription: subscription);
    } catch (e) {
      return PurchaseResult(
        success: false,
        error: 'Ошибка при покупке подписки: ${e.toString()}',
      );
    }
  }
}

class PurchaseResult {
  final bool success;
  final Subscription? subscription;
  final String? error;

  const PurchaseResult({required this.success, this.subscription, this.error});
}
