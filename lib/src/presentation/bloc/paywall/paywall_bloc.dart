import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/purchase_subscription.dart';
import 'paywall_event.dart';
import 'paywall_state.dart';

class PaywallBloc extends Bloc<PaywallEvent, PaywallState> {
  final PurchaseSubscription purchaseSubscription;

  PaywallBloc(this.purchaseSubscription) : super(const PaywallState()) {
    on<PaywallSubscriptionTypeSelected>(_onSubscriptionTypeSelected);
    on<PaywallPurchaseRequested>(_onPurchaseRequested);
    on<PaywallReset>(_onReset);
  }

  void _onSubscriptionTypeSelected(
    PaywallSubscriptionTypeSelected event,
    Emitter<PaywallState> emit,
  ) {
    emit(state.copyWith(selectedType: event.type));
  }

  Future<void> _onPurchaseRequested(
    PaywallPurchaseRequested event,
    Emitter<PaywallState> emit,
  ) async {
    emit(state.copyWith(status: PaywallStatus.loading, isPurchasing: true));

    try {
      final result = await purchaseSubscription(state.selectedType);

      if (result.success) {
        emit(
          state.copyWith(
            status: PaywallStatus.success,
            isPurchasing: false,
            purchasedSubscription: result.subscription,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: PaywallStatus.failure,
            isPurchasing: false,
            error: result.error,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: PaywallStatus.failure,
          isPurchasing: false,
          error: e.toString(),
        ),
      );
    }
  }

  void _onReset(PaywallReset event, Emitter<PaywallState> emit) {
    emit(const PaywallState());
  }
}
