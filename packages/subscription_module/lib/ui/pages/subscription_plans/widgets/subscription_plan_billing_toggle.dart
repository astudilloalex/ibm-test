import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_bloc.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_event.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_state.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_toggle_button.dart';

class SubscriptionPlanBillingToggle extends StatelessWidget {
  const SubscriptionPlanBillingToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.0),
      ),
      padding: const EdgeInsets.all(4.0),
      child: BlocSelector<SubscriptionPlansBloc, SubscriptionPlansState, bool>(
        selector: (state) => state.isYearly,
        builder: (context, isYearly) {
          return Row(
            spacing: 4.0.w,
            mainAxisSize: MainAxisSize.min,
            children: [
              SubscriptionPlanToggleButton(
                onTap: () {
                  if (!isYearly) return;
                  context.read<SubscriptionPlansBloc>().add(
                    const ToggleBillingPeriodEvent(),
                  );
                },
                isActive: !isYearly,
                label: AppLocalizations.of(context)!.monthly,
              ),
              SubscriptionPlanToggleButton(
                onTap: () {
                  if (isYearly) return;
                  context.read<SubscriptionPlansBloc>().add(
                    const ToggleBillingPeriodEvent(),
                  );
                },
                isActive: isYearly,
                label: AppLocalizations.of(context)!.annually,
              ),
            ],
          );
        },
      ),
    );
  }
}
