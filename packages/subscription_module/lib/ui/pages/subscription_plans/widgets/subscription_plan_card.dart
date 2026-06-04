import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subsciption_plan_key_chips.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_card_header.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_card_price.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_features.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_limit_row.dart';

class SubscriptionPlanCard extends StatelessWidget {
  const SubscriptionPlanCard({
    super.key,
    required this.plan,
    required this.isYearly,
    this.isCurrentPlan = false,
    this.onSelect,
  });

  final SubscriptionPlan plan;
  final bool isYearly;
  final bool isCurrentPlan;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        gradient: isCurrentPlan
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.1),
                  AppColors.primary.withValues(alpha: 0.05),
                ],
              )
            : null,
        color: isCurrentPlan
            ? null
            : isDark
            ? colorScheme.surfaceContainerHigh
            : colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrentPlan
              ? AppColors.primary
              : colorScheme.outline.withValues(alpha: 0.2),
          width: isCurrentPlan ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SubscriptionPlanCardHeader(
              subscriptionPlan: plan,
              isCurrentPlan: isCurrentPlan,
            ),
            SizedBox(height: 4.0.h),
            Text(
              plan.description ?? '',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 16.0.h),
            SubscriptionPlanCardPrice(plan: plan, isYearly: isYearly),
            SizedBox(height: 16.0.h),
            SubscriptionPlanLimitRow(
              icon: Icons.business_outlined,
              label: AppLocalizations.of(context)!.companies,
              limit: plan.maxCompanies.toDouble(),
            ),
            SubscriptionPlanLimitRow(
              icon: Icons.people_outline,
              label: AppLocalizations.of(context)!.users,
              limit: plan.maxUsers.toDouble(),
            ),
            SubscriptionPlanLimitRow(
              icon: Icons.receipt_long_outlined,
              label: AppLocalizations.of(context)!.transactionsPerMonth,
              limit: plan.maxTransactionsMonthly.toDouble(),
            ),
            SizedBox(height: 16.0.h),
            SubsciptionPlanKeyChips(plan: plan),
            SizedBox(height: 16.0.h),
            Text(
              AppLocalizations.of(context)!.allFeatures,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 16.0.h),
            Expanded(child: SubscriptionPlanFeatures(features: plan.features)),
            SizedBox(height: 16.0.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isCurrentPlan ? null : onSelect,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCurrentPlan
                      ? colorScheme.outline.withValues(alpha: 0.3)
                      : AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isCurrentPlan
                      ? AppLocalizations.of(context)!.currentPlan
                      : AppLocalizations.of(context)!.selectPlan,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
