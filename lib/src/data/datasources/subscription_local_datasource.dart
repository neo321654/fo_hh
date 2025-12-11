import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/subscription.dart';

abstract class SubscriptionLocalDataSource {
  Future<Subscription?> getSubscription();
  Future<void> saveSubscription(Subscription subscription);
  Future<void> clearSubscription();
}

class SubscriptionLocalDataSourceImpl implements SubscriptionLocalDataSource {
  static const String _subscriptionKey = 'subscription_data';

  final SharedPreferences sharedPreferences;

  SubscriptionLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<Subscription?> getSubscription() async {
    try {
      final subscriptionString = sharedPreferences.getString(_subscriptionKey);
      if (subscriptionString != null) {
        final subscriptionJson =
            json.decode(subscriptionString) as Map<String, dynamic>;
        return Subscription.fromJson(subscriptionJson);
      }
      return null;
    } catch (e, s) {
      log.severe('Error parsing subscription data, clearing...', e, s);
      // If there's an error parsing the data, clear it and return null
      await clearSubscription();
      return null;
    }
  }

  @override
  Future<void> saveSubscription(Subscription subscription) async {
    final subscriptionJson = subscription.toJson();
    final subscriptionString = json.encode(subscriptionJson);
    await sharedPreferences.setString(_subscriptionKey, subscriptionString);
  }

  @override
  Future<void> clearSubscription() async {
    log.info('Removing subscription key from SharedPreferences');
    final result = await sharedPreferences.remove(_subscriptionKey);
    log.info('Subscription key removed, result: $result');
  }
}
