// ignore_for_file: implementation_imports
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';

class ShellAppBarTrailing extends StatelessWidget {
  const ShellAppBarTrailing({
    super.key,
    required this.currentSubscription,
    required this.appBarTrailing,
    required this.onPlanTap,
  });

  final Subscription? currentSubscription;
  final Widget? appBarTrailing;
  final VoidCallback? onPlanTap;

  @override
  Widget build(BuildContext context) {
    if (appBarTrailing != null) return appBarTrailing!;

    // Show plan badge if subscription exists
    if (currentSubscription?.plan != null) {
      return PlanBadge(
        planName: currentSubscription!.plan!.name,
        planType: _getPlanType(currentSubscription!.plan!.name),
        onTap: onPlanTap,
      );
    }

    return const SizedBox.shrink();
  }

  PlanType _getPlanType(String name) {
    return switch (name.toLowerCase()) {
      'basic' || 'basico' || 'básico' => PlanType.basic,
      'professional' || 'profesional' => PlanType.professional,
      'enterprise' || 'empresarial' => PlanType.enterprise,
      'premium' => PlanType.premium,
      _ => PlanType.basic,
    };
  }
}
