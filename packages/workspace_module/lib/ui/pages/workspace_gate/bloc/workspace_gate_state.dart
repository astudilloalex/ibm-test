import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';
import 'package:subscription_module/subscription_module.dart';

final class WorkspaceGateState extends Equatable {
  const WorkspaceGateState({
    this.isLoading = false,
    this.failure,
    this.companies = const <Company>[],
    this.currentSubscription,
  });

  final bool isLoading;
  final List<Company> companies;
  final Failure? failure;
  final Subscription? currentSubscription;

  WorkspaceGateState copyWith({
    bool? isLoading,
    List<Company>? companies,
    Optional<Failure?>? failure,
    Optional<Subscription?>? currentSubscription,
  }) {
    return WorkspaceGateState(
      isLoading: isLoading ?? this.isLoading,
      companies: companies ?? this.companies,
      currentSubscription: currentSubscription == null
          ? this.currentSubscription
          : currentSubscription.isPresent
          ? currentSubscription.value
          : null,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
    );
  }

  @override
  List<Object?> get props {
    return [isLoading, companies, currentSubscription, failure];
  }
}
