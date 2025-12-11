import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/paywall/paywall_bloc.dart';
import '../../bloc/paywall/paywall_event.dart';
import '../../bloc/paywall/paywall_state.dart';
import '../../widgets/custom_button.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/subscription.dart';
import '../../../core/di/injection_container.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PaywallBloc>(),
      child: const PaywallView(),
    );
  }
}

class PaywallView extends StatelessWidget {
  const PaywallView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<PaywallBloc, PaywallState>(
        listener: (context, state) {
          if (state.status == PaywallStatus.success) {
            // Navigate to main screen after successful purchase
            context.go('/main');
          } else if (state.status == PaywallStatus.failure &&
              state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Text(
                  AppStrings.paywallTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                  size: 24,
                ),
                const SizedBox(height: 32),
                // Benefits list
                const Column(
                  children: [
                    BenefitItem(text: AppStrings.benefit1),
                    BenefitItem(text: AppStrings.benefit2),
                    BenefitItem(text: AppStrings.benefit3),
                  ],
                ),
                const SizedBox(height: 40),
                // Subscription options
                Expanded(
                  child: Column(
                    children: [
                      BlocBuilder<PaywallBloc, PaywallState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              SubscriptionCard(
                                type: SubscriptionType.annual,
                                isSelected:
                                    state.selectedType ==
                                    SubscriptionType.annual,
                                onTap: () {
                                  context.read<PaywallBloc>().add(
                                    const PaywallSubscriptionTypeSelected(
                                      SubscriptionType.annual,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              SubscriptionCard(
                                type: SubscriptionType.monthly,
                                isSelected:
                                    state.selectedType ==
                                    SubscriptionType.monthly,
                                onTap: () {
                                  context.read<PaywallBloc>().add(
                                    const PaywallSubscriptionTypeSelected(
                                      SubscriptionType.monthly,
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      ),
                      const Spacer(),
                      BlocBuilder<PaywallBloc, PaywallState>(
                        builder: (context, state) {
                          return CustomButton(
                            text: AppStrings.purchaseButton,
                            isLoading: state.isPurchasing,
                            onPressed: () {
                              context.read<PaywallBloc>().add(
                                const PaywallPurchaseRequested(),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BenefitItem extends StatelessWidget {
  final String text;

  const BenefitItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check, color: AppColors.success, size: 20),
          const SizedBox(width: 12),
          Text(text, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}

class SubscriptionCard extends StatelessWidget {
  final SubscriptionType type;
  final bool isSelected;
  final VoidCallback onTap;

  const SubscriptionCard({
    super.key,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAnnual = type == SubscriptionType.annual;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : AppColors.textSecondary.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textSecondary,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        isAnnual
                            ? AppStrings.annualPlan
                            : AppStrings.monthlyPlan,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (isAnnual) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            AppStrings.discount,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    type.displayPrice,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
