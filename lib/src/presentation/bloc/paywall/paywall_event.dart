import 'package:equatable/equatable.dart';
import '../../../domain/entities/subscription.dart';

abstract class PaywallEvent extends Equatable {
  const PaywallEvent();

  @override
  List<Object?> get props => [];
}

class PaywallSubscriptionTypeSelected extends PaywallEvent {
  final SubscriptionType type;

  const PaywallSubscriptionTypeSelected(this.type);

  @override
  List<Object?> get props => [type];
}

class PaywallPurchaseRequested extends PaywallEvent {
  const PaywallPurchaseRequested();
}

class PaywallReset extends PaywallEvent {
  const PaywallReset();
}
