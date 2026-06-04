import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:subscription_module/src/domain/entities/subscription_period.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_bloc.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_state.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_card.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_error.dart';
import 'package:subscription_module/ui/pages/subscription_plans/widgets/subscription_plan_header.dart';

class SubscriptionPlansPage extends StatelessWidget {
  const SubscriptionPlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return BlocListener<SubscriptionPlansBloc, SubscriptionPlansState>(
      listenWhen: (previous, current) {
        return previous.failure != current.failure ||
            previous.isLoading != current.isLoading;
      },
      listener: (context, state) {
        if (state.isLoading) {
          context.loaderOverlay.show();
        } else {
          context.loaderOverlay.hide();
        }
        // Handle failure
        if (state.failure == null || state.isLoading) return;
        AppTopSnackBar.error(
          context,
          message: state.failure!.localizedMessage(
            AppLocalizations.of(context)!,
          ),
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: GradientBackground(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.0.w,
                      vertical: 16.0.h,
                    ),
                    child: const SubscriptionPlanHeader(),
                  ),
                ),
                // Plans grid
                BlocBuilder<SubscriptionPlansBloc, SubscriptionPlansState>(
                  buildWhen: (previous, current) =>
                      previous.plans != current.plans ||
                      previous.isYearly != current.isYearly ||
                      previous.currentSubscription !=
                          current.currentSubscription ||
                      previous.isLoading != current.isLoading,
                  builder: (context, state) {
                    if (state.isLoading && state.plans.isEmpty) {
                      return const SliverFillRemaining(
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    if (state.failure != null && state.plans.isEmpty) {
                      return SliverFillRemaining(
                        child: SubscriptionPlanError(state: state),
                      );
                    }

                    if (state.plans.isEmpty) {
                      return SliverFillRemaining(
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.noPlansAvailable,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                      );
                    }

                    return SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                      sliver: SliverLayoutBuilder(
                        builder: (context, constraints) {
                          final double maxWidth = constraints.crossAxisExtent;
                          // Responsive: 1 column on mobile, 2 on tablet, 4 on desktop
                          int crossAxisCount = 1;
                          if (maxWidth >= 1200) {
                            crossAxisCount = 4;
                          } else if (maxWidth >= 900) {
                            crossAxisCount = 3;
                          } else if (maxWidth >= 600) {
                            crossAxisCount = 2;
                          }

                          return SliverGrid(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  mainAxisSpacing: 16.0.h,
                                  crossAxisSpacing: 16.0.w,
                                  childAspectRatio: 9 / 16,
                                ),
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final plan = state.plans[index];
                              final bool isCurrentPlan =
                                  state.currentSubscription?.plan?.code ==
                                      plan.code &&
                                  ((state
                                                  .currentSubscription
                                                  ?.periods
                                                  .firstOrNull
                                                  ?.billingCycle ==
                                              SubscriptionBillingCycle.yearly &&
                                          state.isYearly) ||
                                      (state
                                                  .currentSubscription
                                                  ?.periods
                                                  .firstOrNull
                                                  ?.billingCycle ==
                                              SubscriptionBillingCycle
                                                  .monthly &&
                                          !state.isYearly));
                              return SubscriptionPlanCard(
                                plan: plan,
                                isYearly: state.isYearly,
                                isCurrentPlan: isCurrentPlan,
                                onSelect: () {
                                  WhatsAppContactDialog.show(
                                    context,
                                    plan.name,
                                  );
                                },
                              );
                            }, childCount: state.plans.length),
                          );
                        },
                      ),
                    );
                  },
                ),
                SliverToBoxAdapter(child: SizedBox(height: 32.0.h)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
