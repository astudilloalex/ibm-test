import 'package:subscription_module/src/domain/entities/subscription.dart';
import 'package:subscription_module/src/infrastructure/mappers/subscription_period_mapper.dart';
import 'package:subscription_module/src/infrastructure/mappers/subscription_plan_mapper.dart';

class SubscriptionMapper {
  const SubscriptionMapper._();

  static Subscription fromJson(Map<String, dynamic> json) {
    return Subscription(
      code: json['code'] as String,
      trialUsed: json['trialUsed'] as bool,
      plan: json['subscriptionPlan'] != null
          ? SubscriptionPlanMapper.fromJson(
              json['subscriptionPlan'] as Map<String, dynamic>,
            )
          : null,
      periods: (json['subscriptionPeriods'] as List<dynamic>)
          .map(
            (e) => SubscriptionPeriodMapper.fromJson(e as Map<String, dynamic>),
          )
          .toSet(),
    );
  }
}
