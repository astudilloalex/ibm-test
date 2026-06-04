import 'package:equatable/equatable.dart';

enum SubscriptionPeriodState {
  active,
  cancelled,
  expired,
  grace,
  trial;

  bool get isActive =>
      this == SubscriptionPeriodState.active ||
      this == SubscriptionPeriodState.trial;
}

enum SubscriptionBillingCycle {
  monthly,
  yearly;

  String get value => name.toUpperCase();
}

class SubscriptionPeriod extends Equatable {
  const SubscriptionPeriod({
    required this.code,
    required this.amount,
    required this.state,
    required this.billingCycle,
    required this.startDate,
    required this.endDate,
  });

  final String code;
  final double amount;
  final SubscriptionPeriodState state;
  final SubscriptionBillingCycle billingCycle;
  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object?> get props => [startDate, endDate];
}
