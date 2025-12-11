import 'package:equatable/equatable.dart';
import '../../../domain/entities/subscription.dart';

enum PaywallStatus { initial, loading, success, failure }

class PaywallState extends Equatable {
  final PaywallStatus status;
  final SubscriptionType selectedType;
  final bool isPurchasing;
  final String? error;

  const PaywallState({
    this.status = PaywallStatus.initial,
    this.selectedType = SubscriptionType.annual,
    this.isPurchasing = false,
    this.error,
  });

  @override
  List<Object?> get props => [status, selectedType, isPurchasing, error];

  PaywallState copyWith({
    PaywallStatus? status,
    SubscriptionType? selectedType,
    bool? isPurchasing,
    String? error,
  }) {
    return PaywallState(
      status: status ?? this.status,
      selectedType: selectedType ?? this.selectedType,
      isPurchasing: isPurchasing ?? this.isPurchasing,
      error: error ?? this.error,
    );
  }
}
