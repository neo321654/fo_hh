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
    } catch (e) {
      // Log error in production
      return null;
    }
  }

  @override
  Future<void> saveSubscription(Subscription subscription) async {
    try {
      await localDataSource.saveSubscription(subscription);
    } catch (e) {
      // Log error in production
      rethrow;
    }
  }

  @override
  Future<void> clearSubscription() async {
    try {
      await localDataSource.clearSubscription();
    } catch (e) {
      // Log error in production
      rethrow;
    }
  }

  @override
  Future<bool> hasActiveSubscription() async {
    try {
      final subscription = await getSubscription();
      return subscription != null && subscription.isActive;
    } catch (e) {
      // Log error in production
      return false;
    }
  }
}
