import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_feature_chip.dart';

class SubsciptionPlanKeyChips extends StatelessWidget {
  const SubsciptionPlanKeyChips({super.key, required this.plan});

  final SubscriptionPlan plan;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: [
        SubscriptionPlanFeatureChip(
          label: AppLocalizations.of(context)!.multiCurrency,
          enabled: plan.multiCurrency,
        ),
        SubscriptionPlanFeatureChip(
          label: AppLocalizations.of(context)!.advancedReports,
          enabled: plan.advancedReports,
        ),
        SubscriptionPlanFeatureChip(
          label: AppLocalizations.of(context)!.api,
          enabled: plan.apiAccess,
        ),
        SubscriptionPlanFeatureChip(
          label: AppLocalizations.of(context)!.prioritySupport,
          enabled: plan.prioritySupport,
        ),
      ],
    );
  }
}
