import '../../core/utils/logger.dart';
import '../repositories/subscription_repository.dart';

class ClearSubscription {
  final SubscriptionRepository repository;

  ClearSubscription(this.repository);

  Future<void> call() async {
    log.info('Starting to clear subscription');
    await repository.clearSubscription();
    log.info('Subscription cleared from repository');
  }
}
