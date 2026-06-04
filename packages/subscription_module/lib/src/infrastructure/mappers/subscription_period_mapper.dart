import 'package:subscription_module/src/domain/entities/subscription_period.dart';

class SubscriptionPeriodMapper {
  const SubscriptionPeriodMapper._();

  static SubscriptionPeriod fromJson(Map<String, dynamic> json) {
    return SubscriptionPeriod(
      amount: double.parse(json['amount'].toString()),
      billingCycle: SubscriptionBillingCycle.values.firstWhere(
        (e) => e.value == json['billingCycle'],
        orElse: () => SubscriptionBillingCycle.monthly,
      ),
      code: json['code'] as String,
      state: SubscriptionPeriodState.values.firstWhere(
        (e) => e.name == json['state'],
        orElse: () => SubscriptionPeriodState.expired,
      ),
      startDate: DateTime.parse(json['startDate'].toString()),
      endDate: DateTime.parse(json['endDate'].toString()),
    );
  }
}
