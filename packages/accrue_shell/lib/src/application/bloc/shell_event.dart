import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

/// Base class for all shell events.
sealed class ShellEvent extends Equatable {
  const ShellEvent();

  @override
  List<Object?> get props => [];
}

/// Event to initialize the shell with data.
class InitShellEvent extends ShellEvent {
  const InitShellEvent({
    this.companies = const [],
    this.activeCompany,
    this.user,
  });

  /// Initial list of companies.
  final List<Company> companies;

  /// Initial active company.
  final Company? activeCompany;

  /// Current user.
  final User? user;

  @override
  List<Object?> get props => [companies, activeCompany, user];
}

/// Event to change the active company.
class ChangeActiveCompanyEvent extends ShellEvent {
  const ChangeActiveCompanyEvent({required this.company});

  /// The new active company.
  final Company company;

  @override
  List<Object?> get props => [company];
}

/// Event to update companies list.
class UpdateCompaniesEvent extends ShellEvent {
  const UpdateCompaniesEvent({required this.companies});

  /// Updated list of companies.
  final List<Company> companies;

  @override
  List<Object?> get props => [companies];
}

/// Event to update subscription data.
class UpdateSubscriptionEvent extends ShellEvent {
  const UpdateSubscriptionEvent();
}

/// Event to update user data.
class UpdateUserEvent extends ShellEvent {
  const UpdateUserEvent({required this.user});

  /// Updated user data.
  final User? user;

  @override
  List<Object?> get props => [user];
}
