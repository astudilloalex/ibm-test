import 'package:equatable/equatable.dart';
import 'package:subscription_module/src/domain/entities/subscription_period.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';

class Subscription extends Equatable {
  const Subscription({
    required this.code,
    required this.trialUsed,
    required this.plan,
    required this.periods,
  });

  final String code;
  final bool trialUsed;
  final SubscriptionPlan? plan;
  final Set<SubscriptionPeriod> periods;

  @override
  List<Object?> get props => [code, trialUsed, plan, periods];
}
