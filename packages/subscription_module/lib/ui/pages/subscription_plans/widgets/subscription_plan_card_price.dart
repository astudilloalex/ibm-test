import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';

class SubscriptionPlanCardPrice extends StatelessWidget {
  const SubscriptionPlanCardPrice({
    super.key,
    required this.plan,
    required this.isYearly,
  });

  final SubscriptionPlan plan;
  final bool isYearly;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final double price = isYearly ? plan.yearlyPrice : plan.monthlyPrice;
    final String period = isYearly
        ? '/${AppLocalizations.of(context)!.year.toLowerCase()}'
        : '/${AppLocalizations.of(context)!.month.toLowerCase()}';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 4),
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                period,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        if (isYearly) ...[
          SizedBox(height: 4.0.h),
          Text(
            AppLocalizations.of(context)!.saveAmountPerYear(
              '\$${((plan.monthlyPrice * 12) - plan.yearlyPrice).toStringAsFixed(2)}',
            ),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.green,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
