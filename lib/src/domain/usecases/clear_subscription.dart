import '../repositories/subscription_repository.dart';

class ClearSubscription {
  final SubscriptionRepository repository;

  ClearSubscription(this.repository);

  Future<void> call() async {
    await repository.clearSubscription();
  }
}
