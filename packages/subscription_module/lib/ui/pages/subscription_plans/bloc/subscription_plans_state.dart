import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';

final class SubscriptionPlansState extends Equatable {
  const SubscriptionPlansState({
    this.plans = const <SubscriptionPlan>[],
    this.currentSubscription,
    this.isLoading = false,
    this.failure,
    this.selectedPlanCode,
    this.isYearly = false,
  });

  final List<SubscriptionPlan> plans;
  final Subscription? currentSubscription;
  final bool isLoading;
  final Failure? failure;
  final String? selectedPlanCode;
  final bool isYearly;

  @override
  List<Object?> get props => [
    plans,
    currentSubscription,
    isLoading,
    failure,
    selectedPlanCode,
    isYearly,
  ];

  SubscriptionPlansState copyWith({
    List<SubscriptionPlan>? plans,
    Optional<Subscription?>? currentSubscription,
    bool? isLoading,
    Optional<Failure?>? failure,
    Optional<String?>? selectedPlanCode,
    bool? isYearly,
  }) {
    return SubscriptionPlansState(
      plans: plans ?? this.plans,
      currentSubscription: currentSubscription == null
          ? this.currentSubscription
          : currentSubscription.isPresent
          ? currentSubscription.value
          : null,
      isLoading: isLoading ?? this.isLoading,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      selectedPlanCode: selectedPlanCode == null
          ? this.selectedPlanCode
          : selectedPlanCode.isPresent
          ? selectedPlanCode.value
          : null,
      isYearly: isYearly ?? this.isYearly,
    );
  }
}
