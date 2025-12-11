import '../entities/subscription.dart';
import '../repositories/subscription_repository.dart';

class LoadSubscription {
  final SubscriptionRepository repository;

  LoadSubscription(this.repository);

  Future<LoadSubscriptionResult> call() async {
    try {
      final subscription = await repository.getSubscription();

      return LoadSubscriptionResult(success: true, subscription: subscription);
    } catch (e) {
      return LoadSubscriptionResult(
        success: false,
        error: 'Ошибка при загрузке подписки: ${e.toString()}',
      );
    }
  }
}

class LoadSubscriptionResult {
  final bool success;
  final Subscription? subscription;
  final String? error;

  const LoadSubscriptionResult({
    required this.success,
    this.subscription,
    this.error,
  });
}
