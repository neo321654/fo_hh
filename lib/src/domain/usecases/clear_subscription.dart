import '../repositories/subscription_repository.dart';

class ClearSubscription {
  final SubscriptionRepository repository;

  ClearSubscription(this.repository);

  Future<void> call() async {
    print('🔴 ClearSubscription: Starting to clear subscription');
    await repository.clearSubscription();
    print('🔴 ClearSubscription: Subscription cleared from repository');
  }
}
