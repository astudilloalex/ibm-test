// ignore_for_file: implementation_imports
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';

/// State for the shell BLoC.
class ShellState extends Equatable {
  const ShellState({
    this.isLoading = false,
    this.activeCompany,
    this.companies = const [],
    this.currentSubscription,
    this.user,
    this.roles = const <Role>[],
    this.failure,
  });

  /// Whether the shell is loading data.
  final bool isLoading;

  /// The currently active company.
  final Company? activeCompany;

  /// List of all available companies.
  final List<Company> companies;

  /// The current subscription.
  final Subscription? currentSubscription;

  /// The current failure.
  final Failure? failure;

  /// The current user.
  final User? user;

  /// The current roles of the user.
  final List<Role> roles;

  /// Returns the current plan name from subscription.
  String? get currentPlanName => currentSubscription?.plan?.name;

  /// Whether there are multiple companies.
  bool get hasMultipleCompanies => companies.length > 1;

  /// Creates a copy of this state with the given fields replaced.
  ShellState copyWith({
    bool? isLoading,
    Company? activeCompany,
    List<Company>? companies,
    Subscription? currentSubscription,
    List<Role>? roles,
    User? user,
    bool clearActiveCompany = false,
    bool clearSubscription = false,
    bool clearUser = false,
    Optional<Failure?>? failure,
  }) {
    return ShellState(
      isLoading: isLoading ?? this.isLoading,
      activeCompany: clearActiveCompany
          ? null
          : (activeCompany ?? this.activeCompany),
      companies: companies ?? this.companies,
      currentSubscription: clearSubscription
          ? null
          : (currentSubscription ?? this.currentSubscription),
      user: clearUser ? null : (user ?? this.user),
      roles: roles ?? this.roles,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    activeCompany,
    companies,
    currentSubscription,
    user,
    failure,
    roles,
  ];
}
