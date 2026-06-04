import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_bloc.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_event.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_state.dart';

class SubscriptionPlanError extends StatelessWidget {
  const SubscriptionPlanError({super.key, required this.state});

  final SubscriptionPlansState state;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.errorLoadingPlans,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            state.failure?.localizedMessage(AppLocalizations.of(context)!) ??
                AppLocalizations.of(context)!.anUnexpectedErrorOccurred,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.read<SubscriptionPlansBloc>().add(
                const InitSubscriptionPlansEvent(),
              );
            },
            icon: const Icon(Icons.refresh),
            label: Text(AppLocalizations.of(context)!.tryAgain),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
