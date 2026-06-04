import 'package:equatable/equatable.dart';

sealed class SubscriptionPlansEvent extends Equatable {
  const SubscriptionPlansEvent();
}

final class InitSubscriptionPlansEvent extends SubscriptionPlansEvent {
  const InitSubscriptionPlansEvent();

  @override
  List<Object?> get props => [];
}

final class SelectPlanEvent extends SubscriptionPlansEvent {
  const SelectPlanEvent({this.planCode});

  final String? planCode;

  @override
  List<Object?> get props => [planCode];
}

final class ToggleBillingPeriodEvent extends SubscriptionPlansEvent {
  const ToggleBillingPeriodEvent();

  @override
  List<Object?> get props => [];
}
