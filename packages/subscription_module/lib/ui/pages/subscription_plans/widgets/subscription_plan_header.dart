import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_billing_toggle.dart';

class SubscriptionPlanHeader extends StatelessWidget {
  const SubscriptionPlanHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.subscriptionPlans,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(
          AppLocalizations.of(context)!.choosePlanBusinessNeeds,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 16.0.h),
        const SubscriptionPlanBillingToggle(),
      ],
    );
  }
}
