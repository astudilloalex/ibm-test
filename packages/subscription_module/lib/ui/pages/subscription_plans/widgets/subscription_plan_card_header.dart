import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';

class SubscriptionPlanCardHeader extends StatelessWidget {
  const SubscriptionPlanCardHeader({
    super.key,
    required this.subscriptionPlan,
    this.isCurrentPlan = false,
  });

  final SubscriptionPlan subscriptionPlan;
  final bool isCurrentPlan;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          subscriptionPlan.name,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.white : AppColors.darkJungleGreen,
          ),
        ),
        if (isCurrentPlan)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 4.0,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Text(
              AppLocalizations.of(context)!.current,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}
