import '../../core/utils/logger.dart';
import '../../domain/entities/subscription.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../datasources/subscription_local_datasource.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionLocalDataSource localDataSource;

  SubscriptionRepositoryImpl(this.localDataSource);

  @override
  Future<Subscription?> getSubscription() async {
    try {
      return await localDataSource.getSubscription();
    } catch (e, s) {
      log.severe('Error getting subscription', e, s);
      return null;
    }
  }

  @override
  Future<void> saveSubscription(Subscription subscription) async {
    try {
      await localDataSource.saveSubscription(subscription);
    } catch (e, s) {
      log.severe('Error saving subscription', e, s);
      rethrow;
    }
  }

  @override
  Future<void> clearSubscription() async {
    try {
      log.info('Clearing subscription from local data source');
      await localDataSource.clearSubscription();
      log.info('Subscription cleared successfully');
    } catch (e, s) {
      log.severe('Error clearing subscription', e, s);
      rethrow;
    }
  }

  @override
  Future<bool> hasActiveSubscription() async {
    try {
      final subscription = await getSubscription();
      return subscription != null && subscription.isActive;
    } catch (e, s) {
      log.severe('Error checking for active subscription', e, s);
      return false;
    }
  }
}
